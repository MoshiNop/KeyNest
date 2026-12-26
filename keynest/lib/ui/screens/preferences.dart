import 'dart:async';
import 'dart:io';
import 'package:autofill_service/autofill_service.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_async_utils/flutter_async_utils.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/cloud_storage_ui.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_provider.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_sync_state.dart';
import 'package:keynest/cloud_storage/google_drive/google_drive_provider.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_state.dart';
import 'package:keynest/cloud_storage/keynest_cloud_sync_manager.dart';
import 'package:keynest/cloud_storage/webdav/webdav_provider.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_dynamic_icon_service.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/keynest_support_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/keynest_cloud_management_screen.dart';
import 'package:keynest/ui/screens/keynest_data_screens.dart';
import 'package:keynest/ui/screens/keynest_duplicates_screen.dart';
import 'package:keynest/ui/screens/keynest_import_export.dart';
import 'package:keynest/ui/screens/keynest_merge_vaults_screen.dart';
import 'package:keynest/ui/screens/keynest_vault_health_screen.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/screens/master_password_change.dart';
import 'package:keynest/ui/screens/password_generator.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/ui/widgets/keynest_cloud_connect_modal.dart';
import 'package:keynest/ui/widgets/keynest_lock.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/app_languages.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

final _logger = Logger('preferences');

class PreferencesScreen extends StatelessWidget {
  static Route<void> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: const RouteSettings(name: '/preferences'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (context) => PreferencesScreen(),
      );
    }
    return KeyNestPushPageRoute(
      settings: const RouteSettings(name: '/preferences'),
      builder: (context) => PreferencesScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          loc.preferenceTitle,
        ),
        actions: [
          PreferencesOverflowMenuAction(),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: Scrollbar(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          child: PreferencesBody(),
        ),
      ),
    );
  }
}

class PreferencesBody extends StatefulWidget {
  @override
  _PreferencesBodyState createState() => _PreferencesBodyState();
}

class _PreferencesBodyState extends State<PreferencesBody>
    with StreamSubscriberMixin, WidgetsBindingObserver {
  KdbxBloc? _kdbxBloc;
  bool _isSyncingVaults = false;
  bool _isSyncingDropbox = false;
  String? _dropboxSyncStatus;
  bool _isSyncingGoogleDrive = false;
  String? _googleDriveSyncStatus;

  AutofillServiceStatus? _autofillStatus;
  AutofillPreferences? _autofillPrefs;

  /// Browsers which will not forward anything to us until the user enables
  /// third party autofill in the browser settings.
  List<BrowserAutofillStatus> _browsersWithoutAutofill = [];

  late AppDataBloc _appDataBloc;
  AppData? _appData;

  Analytics get _analytics => context.read<Analytics>();

  late final Future<AppInfo> _appInfo = context.read<Env>().getAppInfo();

  @override
  void initState() {
    super.initState();
    _autofillStatus = AutofillService.statusNotifier.value;
    WidgetsBinding.instance.addObserver(this);
    _doInit();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // the user might have changed autofill settings of the system or of a
      // browser while we were in the background.
      _doInit();
    }
  }

  Future<void> _doInit() async {
    if (KeyNestPlatform.isWeb) {
      return;
    }
    final autofill = AutofillService();
    final status = await autofill.status();
    AutofillPreferences? prefs;
    List<BrowserAutofillStatus> browsersWithoutAutofill = [];
    if (status != AutofillServiceStatus.unsupported) {
      prefs = await autofill.getPreferences();
      browsersWithoutAutofill = (await autofill.getBrowserAutofillStatus())
          .where((browser) => !browser.thirdPartyModeEnabled)
          .toList();
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _autofillStatus = status;
      _autofillPrefs = prefs;
      _browsersWithoutAutofill = browsersWithoutAutofill;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_kdbxBloc == null) {
      _kdbxBloc = Provider.of<KdbxBloc>(context);
      _appDataBloc = Provider.of<AppDataBloc>(context);
      handleSubscription(
        _appDataBloc.store.onValueChangedAndLoad.listen((appData) {
          setState(() {
            _appData = appData;
          });
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appData = _appData;
    if (appData == null) {
      return const Center(child: KeyNestLoader());
    }
    final loc = AppLocalizations.of(context);
    final env = Provider.of<Env>(context);
    final commonFields = context.watch<CommonFields>();
    final cloudStorageBloc = context.watch<CloudStorageBloc>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Autofill Hero Card
        if (_autofillStatus != AutofillServiceStatus.unsupported &&
            _autofillPrefs != null) ...[
          KeyNestSettingsGroup(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const KeyNestSettingsTile(
                    title: 'Fill passwords anywhere',
                    subtitle:
                        'KeyNest can fill logins automatically in apps and browsers.',
                    icon: KeyNestSymbols.flashOn,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          tooltip: 'Autofill Diagnostics',
                          icon: const Icon(
                            KeyNestSymbols.troubleshoot,
                            size: 22,
                          ),
                          onPressed: () => _showAutofillDiagnostics(context),
                        ),
                        const SizedBox(width: 8),
                        if (_autofillStatus == AutofillServiceStatus.enabled)
                          Flexible(
                            child: FilledButton.tonalIcon(
                              style: keyNestTonalButton(context),
                              icon: const Icon(KeyNestSymbols.check, size: 18),
                              label: const Text('Autofill Active'),
                              onPressed: () async {
                                final confirmed =
                                    await DialogUtils.showConfirmDialog(
                                      context: context,
                                      params: ConfirmDialogParams(
                                        title: 'Turn Off Autofill?',
                                        content:
                                            'KeyNest will no longer fill in passwords in other apps and websites.',
                                        positiveButtonText: 'Turn Off',
                                      ),
                                    );
                                if (!confirmed) {
                                  return;
                                }
                                await AutofillService()
                                    .disableAutofillServices();
                                await AutofillService().clearAllCredentials();
                                await _doInit();
                              },
                            ),
                          )
                        else if (_autofillStatus ==
                            AutofillServiceStatus.disabled)
                          Flexible(
                            child: FilledButton.icon(
                              icon: const Icon(
                                KeyNestSymbols.touchApp,
                                size: 18,
                              ),
                              label: const Text('Turn on Autofill'),
                              onPressed: () async {
                                await AutofillService()
                                    .requestSetAutofillService();
                                await _doInit();
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              for (final browser in _browsersWithoutAutofill)
                KeyNestSettingsTile(
                  title: loc.browserAutofillThirdPartyModeTitle(browser.label),
                  subtitle: loc.browserAutofillThirdPartyModeSubtitle(
                    browser.label,
                  ),
                  icon: KeyNestSymbols.openInBrowser,
                  hasIconButtonAtEnd: true,
                  trailing: KeyNestRowAction(
                    tooltip: 'Open autofill settings',
                    size: keyNestRowActionSize,
                    icon: KeyNestSymbols.openInNew,
                    onPressed: () async {
                      await AutofillService().openBrowserAutofillSettings(
                        browser.packageName,
                      );
                    },
                  ),
                ),
            ],
          ),
        ],

        // Security Settings
        KeyNestSettingsGroup(
          header: loc.preferencesSecurityHeader,
          headerIcon: KeyNestSymbols.security,
          children: [
            KeyNestSettingsTile(
              title: loc.changeMasterPasswordActionLabel,
              subtitle: loc.preferencesChangeMasterPasswordSubtitle,
              icon: KeyNestSymbols.password,
              onTap: () {
                Navigator.of(context).push(
                  MasterPasswordChangeScreen.route(),
                );
              },
            ),
            KeyNestSettingsTile(
              title: loc.lockAllFiles,
              subtitle: loc.preferencesLockAllSubtitle,
              icon: KeyNestSymbols.lock,
              trailing: const SizedBox.shrink(),
              onTap: () async {
                final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
                if (kdbxBloc.openedFilesWithSources.isNotEmpty) {
                  await keyNestLockVaults(context);
                }
              },
            ),
            KeyNestSettingsTile(
              title: loc.clearQuickUnlock,
              subtitle: loc.clearQuickUnlockSubtitle,
              icon: KeyNestSymbols.fingerprint,
              onTap: () async {
                final confirmed = await DialogUtils.showConfirmDialog(
                  context: context,
                  params: ConfirmDialogParams(
                    title: loc.clearQuickUnlock,
                    content: loc.preferencesClearQuickUnlockConfirm,
                    destructive: true,
                  ),
                );
                if (!confirmed || !context.mounted) {
                  return;
                }
                final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
                await kdbxBloc.closeAllFiles(clearQuickUnlock: true);
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                    ..clearSnackBars()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(loc.clearQuickUnlockSuccess),
                        duration: const Duration(milliseconds: 1800),
                      ),
                    );
                  await SelectFileScreen.navigate(context);
                }
              },
            ),
            if (KeyNestPlatform.isAndroid)
              KeyNestSettingsTile(
                title: loc.preferenceAllowScreenshots,
                subtitle: loc.preferencesAllowScreenshotsSubtitle,
                icon: KeyNestSymbols.cameraAlt,
                trailing: Switch(
                  value: !appData.secureWindowOrDefault,
                  onChanged: (value) {
                    final secureEnabled = !value;
                    _appDataBloc.update(
                      (builder, data) => builder.secureWindow = secureEnabled,
                    );
                    _analytics.events.trackPreferences(
                      setting: 'allowScreenshots',
                      to: '$value',
                    );
                  },
                ),
              ),
          ],
        ),

        // Vault & Storage Settings
        KeyNestSettingsGroup(
          header: loc.preferencesVaultStorageHeader,
          hue: KeyNestHue.teal,
          headerIcon: KeyNestSymbols.folderOpen,
          children: [
            KeyNestSettingsTile(
              title: loc.preferencesManageVaultsTitle,
              subtitle: loc.preferencesManageVaultsSubtitle(
                _kdbxBloc?.openedFiles.length ?? 0,
              ),
              icon: KeyNestSymbols.folderOpen,
              onTap: () {
                Navigator.of(context).push(KeyNestVaultManagerScreen.route());
              },
            ),
          ],
        ),

        // Dedicated Vault Merge Settings
        KeyNestSettingsGroup(
          header: loc.preferencesVaultMergeHeader,
          hue: KeyNestHue.teal,
          headerIcon: KeyNestSymbols.mergeType,
          children: [
            KeyNestSettingsTile(
              title: loc.mergeVaultsTitle,
              subtitle: loc.preferencesMergeVaultsSubtitle,
              icon: KeyNestSymbols.mergeType,
              onTap: () {
                Navigator.of(context).push(KeyNestMergeVaultsScreen.route());
              },
            ),
          ],
        ),

        // Cloud Storage Services
        KeyNestSettingsGroup(
          header: loc.preferencesCloudHeader,
          hue: KeyNestHue.green,
          headerIcon: KeyNestSymbols.cloud,
          children: [
            _buildCloudProviderTile(
              provider: cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                (p) => p is GoogleDriveProvider,
              ),
              name: 'Google Drive',
              subtitle: loc.preferencesGoogleDriveSubtitle,
              icon: FontAwesomeIcons.googleDrive,
            ),
            if ((cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                          (p) => p is GoogleDriveProvider,
                        )
                        as GoogleDriveProvider?)
                    ?.isAuthenticated ==
                true) ...[
              _buildGoogleDriveSyncTile(
                cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                      (p) => p is GoogleDriveProvider,
                    )!
                    as GoogleDriveProvider,
              ),
              _buildGoogleDriveRestoreTile(
                cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                      (p) => p is GoogleDriveProvider,
                    )!
                    as GoogleDriveProvider,
              ),
            ],
            _buildCloudProviderTile(
              provider: cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                (p) => p is DropboxProvider,
              ),
              name: 'Dropbox',
              subtitle: loc.preferencesDropboxSubtitle,
              icon: FontAwesomeIcons.dropbox,
            ),
            if ((cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                          (p) => p is DropboxProvider,
                        )
                        as DropboxProvider?)
                    ?.isAuthenticated ==
                true) ...[
              _buildDropboxSyncTile(
                cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                      (p) => p is DropboxProvider,
                    )!
                    as DropboxProvider,
              ),
              _buildDropboxRestoreTile(
                cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                      (p) => p is DropboxProvider,
                    )!
                    as DropboxProvider,
              ),
            ],
            _buildCloudProviderTile(
              provider: cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                (p) => p is WebDavProvider,
              ),
              name: 'WebDAV / Nextcloud',
              subtitle: loc.preferencesWebDavSubtitle,
              icon: FontAwesomeIcons.server,
            ),
            KeyNestSettingsTile(
              title: loc.preferencesSyncOpenVaultsTitle,
              subtitle: _isSyncingVaults
                  ? loc.preferencesSyncOpenVaultsBusy
                  : loc.preferencesSyncOpenVaultsSubtitle,
              icon: KeyNestSymbols.sync,
              isBusy: _isSyncingVaults,
              onTap: _isSyncingVaults ? null : _syncOpenVaults,
            ),
          ],
        ),

        // Security & Auto-Lock Settings
        KeyNestSettingsGroup(
          header: loc.preferencesAutoLockHeader,
          hue: KeyNestHue.indigo,
          headerIcon: KeyNestSymbols.lockClock,
          children: [
            Builder(
              builder: (tileCtx) => KeyNestSettingsTile(
                title: loc.preferencesAutoLockTitle,
                subtitle: loc.preferencesAutoLockTimeout(
                  _autoLockLabel(
                    loc,
                    SecuritySettingsStore.instance.autoLockSeconds,
                  ),
                ),
                icon: KeyNestSymbols.timer,
                trailing: const KeyNestTileChevron(
                  icon: KeyNestSymbols.unfoldMore,
                ),
                onTap: () => _showAutoLockPicker(tileCtx),
              ),
            ),
            Builder(
              builder: (tileCtx) => KeyNestSettingsTile(
                title: loc.preferencesClipboardClearTitle,
                subtitle: loc.preferencesClipboardClearAfter(
                  _clipboardClearLabel(
                    loc,
                    SecuritySettingsStore.instance.clipboardClearSeconds,
                  ),
                ),
                icon: KeyNestSymbols.contentPasteOff,
                trailing: const KeyNestTileChevron(
                  icon: KeyNestSymbols.unfoldMore,
                ),
                onTap: () => _showClipboardClearPicker(tileCtx),
              ),
            ),
          ],
        ),

        // Data Management
        KeyNestSettingsGroup(
          header: loc.preferencesDataHeader,
          hue: KeyNestHue.amber,
          headerIcon: KeyNestSymbols.dns,
          children: [
            KeyNestSettingsTile(
              title: loc.importExportTitle,
              subtitle: loc.preferencesImportExportSubtitle,
              icon: KeyNestSymbols.swapVert,
              onTap: () {
                Navigator.of(context).push(KeyNestImportExportScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: loc.preferencesVaultHealthTitle,
              subtitle: loc.preferencesVaultHealthSubtitle,
              icon: KeyNestSymbols.healthAndSafety,
              onTap: () {
                Navigator.of(context).push(KeyNestVaultHealthScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: loc.preferencesDuplicatesTitle,
              subtitle: loc.preferencesDuplicatesSubtitle,
              icon: KeyNestSymbols.copyAll,
              onTap: () {
                Navigator.of(context).push(KeyNestDuplicatesScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: loc.preferencesCategoriesTitle,
              subtitle: loc.preferencesCategoriesSubtitle,
              icon: KeyNestSymbols.category,
              onTap: () {
                Navigator.of(
                  context,
                ).push(KeyNestManageCategoriesScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: loc.preferencesRecentlyDeletedTitle,
              subtitle: loc.preferencesRecentlyDeletedSubtitle,
              icon: KeyNestSymbols.delete,
              onTap: () {
                Navigator.of(
                  context,
                ).push(KeyNestRecentlyDeletedScreen.route());
              },
            ),
          ],
        ),

        // Tools
        KeyNestSettingsGroup(
          header: loc.preferencesToolsHeader,
          hue: KeyNestHue.coral,
          headerIcon: KeyNestSymbols.buildCircle,
          children: [
            KeyNestSettingsTile(
              title: loc.generatePassword,
              subtitle: loc.preferencesGeneratePasswordSubtitle,
              icon: KeyNestSymbols.shuffle,
              onTap: () {
                Navigator.of(context).push(
                  PasswordGeneratorScreen.route(
                    finishButton: FinishButtonStyle.save,
                  ),
                );
              },
            ),
            if (KeyboardHandler.supportsSystemWideShortcuts)
              KeyNestSettingsTile(
                title: loc.preferenceEnableSystemWideShortcuts,
                subtitle: loc.preferenceEnableSystemWideShortcutsHelp,
                icon: KeyNestSymbols.keyboard,
                trailing: Switch(
                  value: appData.systemWideShortcuts,
                  onChanged: (value) {
                    _analytics.events.trackPreferences(
                      setting: 'systemWideShortcuts',
                      to: '$value',
                    );
                    _appDataBloc.update(
                      (builder, data) => builder.systemWideShortcuts = value,
                    );
                  },
                ),
              ),
          ],
        ),

        // Appearance Settings
        KeyNestSettingsGroup(
          header: loc.preferencesAppearanceHeader,
          hue: KeyNestHue.orchid,
          headerIcon: KeyNestSymbols.palette,
          children: [
            KeyNestSettingsTile(
              title: loc.preferenceTheme,
              subtitle: appData.theme == null
                  ? loc.preferenceSystemDefault
                  : appData.theme == AppDataTheme.light
                  ? loc.preferenceThemeLight
                  : loc.preferenceThemeDark,
              icon: KeyNestSymbols.palette,
              trailing: KeyNestTileChevron(
                icon: switch (appData.theme) {
                  AppDataTheme.light => KeyNestSymbols.lightMode,
                  AppDataTheme.dark => KeyNestSymbols.darkMode,
                  _ => KeyNestSymbols.brightnessAuto,
                },
              ),
              onTap: () async {
                final newTheme = await _appDataBloc.updateNextTheme();
                _analytics.events.trackPreferences(
                  setting: 'theme',
                  to: '$newTheme',
                );
              },
            ),
            Builder(
              builder: (tileCtx) => KeyNestSettingsTile(
                title: loc.preferenceLanguage,
                subtitle: _languageLabel(loc, _languageOf(appData)),
                icon: KeyNestSymbols.language,
                trailing: const KeyNestTileChevron(
                  icon: KeyNestSymbols.unfoldMore,
                ),
                onTap: () => _showLanguagePicker(tileCtx, _languageOf(appData)),
              ),
            ),
            KeyNestSettingsTile(
              title: loc.preferencesWebsiteIconsTitle,
              subtitle: loc.preferencesWebsiteIconsSubtitle(
                commonFields.url.displayName,
              ),
              icon: KeyNestSymbols.imageSearch,
              trailing: Switch(
                value:
                    appData.fetchWebsiteIcons ??
                    env.featureFetchWebsiteIconEnabledByDefault,
                onChanged: (value) {
                  _analytics.events.trackPreferences(
                    setting: 'fetchWebsiteIcons',
                    to: '$value',
                  );
                  KeyNestDynamicIconService.instance.networkFetchEnabled =
                      value;
                  _appDataBloc.update(
                    (builder, data) => builder.fetchWebsiteIcons = value,
                  );
                },
              ),
            ),
          ],
        ),

        // About KeyNest
        KeyNestSettingsGroup(
          header: loc.menuItemAbout,
          hue: KeyNestHue.neutral,
          headerIcon: KeyNestSymbols.info,
          children: [
            FutureBuilder(
              future: _appInfo,
              builder: (context, snapshot) => KeyNestSettingsTile(
                title: loc.preferencesAboutTitle,
                subtitle: [
                  loc.preferencesAboutSubtitle,
                  if (snapshot.data case final info?) 'v${info.version}',
                ].join(' • '),
                icon: KeyNestSymbols.shield,
                onTap: () => KeyNestSupportService.openAbout(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _autoLockLabel(AppLocalizations loc, int seconds) {
    if (seconds == 0) {
      return loc.preferencesAutoLockImmediate;
    }
    if (seconds < 0) {
      return loc.preferencesNever;
    }
    return loc.preferencesMinutes(seconds ~/ 60);
  }

  String _clipboardClearLabel(AppLocalizations loc, int seconds) {
    if (seconds < 0) {
      return loc.preferencesNever;
    }
    return loc.preferencesSeconds(seconds);
  }

  void _showAutoLockPicker(BuildContext context) {
    final loc = context.loc;
    final current = SecuritySettingsStore.instance.autoLockSeconds;
    final options = <int, String>{
      0: loc.preferencesAutoLockImmediate,
      60: loc.preferencesMinutes(1),
      300: loc.preferencesMinutesRecommended(5),
      900: loc.preferencesMinutes(15),
      -1: loc.preferencesNeverNotRecommended,
    };

    _showChoice(
      context,
      title: loc.preferencesAutoLockTitle,
      message: loc.preferencesAutoLockMessage,
      icon: KeyNestSymbols.timer,
      options: options,
      current: current,
      onSelected: (value) =>
          SecuritySettingsStore.instance.save(autoLockSeconds: value),
    );
  }

  /// Code of the chosen language, or null while the app follows the system.
  static String? _languageOf(AppData appData) =>
      localeFromSetting(appData.localeOverride)?.languageCode;

  static String _languageLabel(AppLocalizations loc, String? code) =>
      appLanguageNames[code] ?? loc.preferenceSystemDefault;

  void _showLanguagePicker(BuildContext context, String? current) {
    final loc = context.loc;
    _showChoice<String?>(
      context,
      title: loc.preferenceLanguage,
      message: loc.preferencesLanguageMessage,
      icon: KeyNestSymbols.language,
      options: {
        null: loc.preferenceSystemDefault,
        for (final locale in AppLocalizations.supportedLocales)
          locale.languageCode: _languageLabel(loc, locale.languageCode),
      },
      current: current,
      onSelected: _appDataBloc.updateLanguage,
    );
  }

  void _showClipboardClearPicker(BuildContext context) {
    final loc = context.loc;
    final current = SecuritySettingsStore.instance.clipboardClearSeconds;
    final options = <int, String>{
      30: loc.preferencesSecondsRecommended(30),
      60: loc.preferencesSeconds(60),
      90: loc.preferencesSeconds(90),
      -1: loc.preferencesNever,
    };

    _showChoice(
      context,
      title: loc.preferencesClipboardClearTitle,
      message: loc.preferencesClipboardClearMessage,
      icon: KeyNestSymbols.contentPasteOff,
      options: options,
      current: current,
      onSelected: (value) =>
          SecuritySettingsStore.instance.save(clipboardClearSeconds: value),
    );
  }

  /// Lets the user pick one of [options]: in a popover over the row on a
  /// desktop, in a sheet on a phone.
  void _showChoice<T>(
    BuildContext context, {
    required String title,
    required String message,
    required IconData icon,
    required Map<T, String> options,
    required T current,
    required Future<void> Function(T value) onSelected,
  }) {
    Widget buildContent(BuildContext routeContext) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KeyNestPanelHeader(title: title, message: message, icon: icon),
        const SizedBox(height: 16),
        for (final option in options.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: KeyNestPickerRow(
              label: option.value,
              isSelected: current == option.key,
              onTap: () {
                Navigator.of(routeContext).pop();
                onSelected(option.key).then((_) {
                  if (mounted) {
                    setState(() {});
                  }
                });
              },
            ),
          ),
      ],
    );

    if (KeyNestPlatform.isDesktopOrWeb) {
      showAnchoredPopover<void>(
        anchorContext: context,
        width: 380,
        centerOnAnchor: true,
        builder: (popContext) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: buildContent(popContext),
        ),
      );
      return;
    }

    KeyNestBottomSheet.show<void>(
      context: context,
      builder: (sheetContext) =>
          KeyNestBottomSheet(child: buildContent(sheetContext)),
    );
  }

  Widget _buildCloudProviderTile({
    required CloudStorageProvider? provider,
    required String name,
    required String subtitle,
    required dynamic icon,
  }) {
    if (provider == null) {
      return const SizedBox.shrink();
    }
    final loc = context.loc;
    final isAuthed = provider.isAuthenticated;
    return KeyNestSettingsTile(
      title: name,
      titleWidget: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 4,
        children: [
          Text(
            name,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (isAuthed)
            KeyNestStatusLine(
              loc.preferencesCloudConnected,
              icon: KeyNestSymbols.checkCircleFilled,
              tone: KeyNestSemanticTone.success,
            ),
        ],
      ),
      subtitle: isAuthed ? loc.preferencesCloudConnectedSubtitle : subtitle,
      icon: icon,
      hasIconButtonAtEnd: isAuthed,
      action: isAuthed
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                KeyNestRowAction(
                  tooltip: loc.preferencesCloudConfigure(name),
                  size: keyNestRowActionSize,
                  icon: KeyNestSymbols.settings,
                  onPressed: () async {
                    await KeyNestCloudConnectModal.show(context, provider);
                    if (mounted) {
                      context.read<CloudStorageBloc>().notifyAuthChanged();
                      setState(() {});
                    }
                  },
                ),
                KeyNestRowAction(
                  tooltip: loc.preferencesCloudDisconnect(name),
                  size: keyNestRowActionSize,
                  icon: KeyNestSymbols.linkOff,
                  onPressed: () async {
                    final confirmed = await DialogUtils.showConfirmDialog(
                      context: context,
                      params: ConfirmDialogParams(
                        title: loc.preferencesCloudDisconnect(name),
                        content: loc.preferencesCloudDisconnectConfirm(name),
                        destructive: true,
                      ),
                    );
                    if (!confirmed || !mounted) {
                      return;
                    }
                    await provider.logout();
                    if (mounted) {
                      context.read<CloudStorageBloc>().notifyAuthChanged();
                      setState(() {});
                      ScaffoldMessenger.of(context)
                        ..clearSnackBars()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(
                              loc.preferencesCloudDisconnected(name),
                            ),
                            duration: const Duration(milliseconds: 1800),
                          ),
                        );
                    }
                  },
                ),
              ],
            )
          : FilledButton.tonal(
              style: keyNestRowButton(context),
              onPressed: () async {
                final connected = await KeyNestCloudConnectModal.show(
                  context,
                  provider,
                );
                if (connected == true && mounted) {
                  context.read<CloudStorageBloc>().notifyAuthChanged();
                  setState(() {});
                  ScaffoldMessenger.of(context)
                    ..clearSnackBars()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(
                          loc.preferencesCloudConnectSuccess(name),
                        ),
                        duration: const Duration(milliseconds: 1800),
                      ),
                    );
                }
              },
              child: Text(loc.preferencesCloudConnect),
            ),
      onTap: () async {
        if (isAuthed) {
          if (provider is GoogleDriveProvider || provider is DropboxProvider) {
            Navigator.of(
              context,
            ).push(KeyNestCloudManagementScreen.route(provider));
          } else {
            Navigator.of(context).push(CloudStorageSelector.route(provider));
          }
        } else {
          final connected = await KeyNestCloudConnectModal.show(
            context,
            provider,
          );
          if (connected == true && mounted) {
            context.read<CloudStorageBloc>().notifyAuthChanged();
            setState(() {});
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Text(loc.preferencesCloudConnectSuccess(name)),
                  duration: const Duration(milliseconds: 1800),
                ),
              );
          }
        }
      },
    );
  }

  Widget _buildGoogleDriveSyncTile(GoogleDriveProvider google) {
    final loc = context.loc;
    return KeyNestSettingsTile(
      title: loc.preferencesCloudSyncTitle('Google Drive'),
      subtitle: _googleDriveSyncStatus ?? loc.preferencesCloudSyncHint,
      icon: KeyNestSymbols.cloudSync,
      isBusy: _isSyncingGoogleDrive,
      action: _isSyncingGoogleDrive
          ? null
          : FilledButton.tonal(
              style: keyNestRowButton(context),
              onPressed: () => _syncGoogleDrive(google),
              child: Text(loc.preferencesCloudSyncNow),
            ),
      onTap: _isSyncingGoogleDrive ? null : () => _syncGoogleDrive(google),
    );
  }

  Widget _buildGoogleDriveRestoreTile(GoogleDriveProvider google) {
    final loc = context.loc;
    return KeyNestSettingsTile(
      title: loc.preferencesCloudRestoreTitle('Google Drive'),
      subtitle: loc.preferencesCloudRestoreSubtitle,
      icon: KeyNestSymbols.history,
      onTap: () => _showGoogleDriveBackupsSheet(context, google),
    );
  }

  Future<void> _syncGoogleDrive(GoogleDriveProvider google) async {
    if (_isSyncingGoogleDrive) {
      return;
    }
    final loc = context.loc;
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();
    if (openedList.isEmpty) {
      if (mounted) {
        await DialogUtils.showSimpleAlertDialog(
          context,
          loc.preferencesNoOpenVaultsTitle,
          loc.preferencesCloudNoOpenVaults('Google Drive'),
          routeAppend: 'gdriveNoVaults',
        );
      }
      return;
    }

    setState(() {
      _isSyncingGoogleDrive = true;
      _googleDriveSyncStatus = loc.preferencesCloudSyncing('Google Drive');
    });

    try {
      for (final opened in openedList) {
        final result = await KeyNestCloudSyncManager.instance.syncVault(
          provider: google,
          source: opened.fileSource,
          openedFile: opened,
          kdbxBloc: kdbxBloc,
        );

        if (mounted) {
          setState(() {
            _googleDriveSyncStatus = result.message;
          });
        }

        if (mounted) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  result.message ??
                      (result.isSuccess
                          ? loc.preferencesSyncCompleted
                          : loc.preferencesSyncFailed),
                ),
                backgroundColor: result.isSuccess ? null : KeyNestPalette.error,
                duration: const Duration(seconds: 3),
              ),
            );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _googleDriveSyncStatus = loc.preferencesSyncError('$e');
        });
      }
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(loc.preferencesSyncFailedError('$e')),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSyncingGoogleDrive = false;
        });
      }
    }
  }

  Future<void> _showBackupsSheet(
    BuildContext context, {
    required String title,
    required List<_VaultBackup> backups,
    required Future<Object?> Function(String vaultId, Uint8List bytes)
    createSnapshot,
  }) async {
    final loc = context.loc;
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();
    KdbxOpenedFile? vaultOf(_VaultBackup backup) =>
        openedList.firstWhereOrNull(
          (of) => of.fileSource.uuid == backup.vaultId,
        ) ??
        (openedList.length == 1 ? openedList.single : null);

    final backup = await KeyNestBottomSheet.show<_VaultBackup>(
      context: context,
      child: Builder(
        builder: (sheetContext) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KeyNestPanelHeader(
              title: title,
              message: loc.preferencesBackupsMessage,
              icon: KeyNestSymbols.settingsBackupRestore,
            ),
            const SizedBox(height: 16),
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                for (final b in backups)
                  KeyNestSettingsTile(
                    icon: KeyNestSymbols.settingsBackupRestore,
                    title: b.name,
                    subtitle: switch (vaultOf(b)) {
                      final vault? => KeyNestVaultScope.cleanVaultName(
                        kdbxBloc,
                        vault.kdbxFile,
                      ),
                      null => loc.preferencesBackupVaultNotOpen,
                    },
                    action: vaultOf(b) == null
                        ? null
                        : FilledButton.tonal(
                            style: keyNestRowButton(sheetContext),
                            onPressed: () => Navigator.of(sheetContext).pop(b),
                            child: Text(loc.commonRestore),
                          ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
    if (backup == null || !context.mounted) {
      return;
    }
    final target = vaultOf(backup)!;
    final name = KeyNestVaultScope.cleanVaultName(kdbxBloc, target.kdbxFile);
    final confirmed = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: loc.preferencesRestoreBackupTitle,
        content: loc.preferencesRestoreBackupConfirm(name, backup.name),
        positiveButtonText: loc.commonRestore,
      ),
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context, rootNavigator: true);
    try {
      final bytes = await File(backup.path).readAsBytes();
      if (target.kdbxFile.isDirty) {
        await kdbxBloc.saveFile(target.kdbxFile);
      }
      await kdbxBloc.waitForPendingSaves();
      final current = kdbxBloc.fileForKdbxFile(target.kdbxFile);
      await createSnapshot(
        current.fileSource.uuid,
        current.kdbxFileContent.content,
      );
      await kdbxBloc.restoreBackup(current, bytes);
      // Open pages still show entries of the replaced contents.
      unawaited(
        navigator.pushAndRemoveUntil(MainAppScaffold.route(), (_) => false),
      );
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(loc.preferencesRestoreBackupSuccess(name))),
        );
    } catch (e, stackTrace) {
      _logger.warning('Restoring a backup failed', e, stackTrace);
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              e is StateError
                  ? loc.preferencesRestoreBackupNotPossible(e.message)
                  : loc.preferencesRestoreBackupError('$e'),
            ),
            backgroundColor: KeyNestPalette.error,
          ),
        );
    }
  }

  Future<void> _showGoogleDriveBackupsSheet(
    BuildContext context,
    GoogleDriveProvider google,
  ) async {
    final loc = context.loc;
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();
    final backups = <GoogleDriveBackupInfo>[];
    for (final opened in openedList) {
      final vBackups = await google.stateStore.listBackups(
        opened.fileSource.uuid,
      );
      backups.addAll(vBackups);
    }
    if (backups.isEmpty && openedList.isNotEmpty) {
      backups.addAll(await google.stateStore.listBackups('default'));
    }
    backups.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    if (!context.mounted) {
      return;
    }

    if (backups.isEmpty) {
      await DialogUtils.showSimpleAlertDialog(
        context,
        loc.preferencesNoBackupsTitle,
        loc.preferencesCloudNoBackups('Google Drive'),
        routeAppend: 'gdriveBackupsEmpty',
      );
      return;
    }

    await _showBackupsSheet(
      context,
      title: loc.preferencesCloudBackupsTitle('Google Drive'),
      backups: [
        for (final b in backups)
          (vaultId: b.vaultId, name: b.displayName, path: b.filePath),
      ],
      createSnapshot: (vaultId, bytes) => google.stateStore.createBackup(
        vaultId: vaultId,
        currentVaultBytes: bytes,
      ),
    );
  }

  Widget _buildDropboxSyncTile(DropboxProvider dropbox) {
    final loc = context.loc;
    return KeyNestSettingsTile(
      title: loc.preferencesCloudSyncTitle('Dropbox'),
      subtitle: _dropboxSyncStatus ?? loc.preferencesCloudSyncHint,
      icon: KeyNestSymbols.cloudSync,
      isBusy: _isSyncingDropbox,
      action: _isSyncingDropbox
          ? null
          : FilledButton.tonal(
              style: keyNestRowButton(context),
              onPressed: () => _syncDropbox(dropbox),
              child: Text(loc.preferencesCloudSyncNow),
            ),
      onTap: _isSyncingDropbox ? null : () => _syncDropbox(dropbox),
    );
  }

  Widget _buildDropboxRestoreTile(DropboxProvider dropbox) {
    final loc = context.loc;
    return KeyNestSettingsTile(
      title: loc.preferencesCloudRestoreTitle('Dropbox'),
      subtitle: loc.preferencesCloudRestoreSubtitle,
      icon: KeyNestSymbols.history,
      onTap: () => _showDropboxBackupsSheet(context, dropbox),
    );
  }

  Future<void> _syncDropbox(DropboxProvider dropbox) async {
    if (_isSyncingDropbox) {
      return;
    }
    final loc = context.loc;
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();
    if (openedList.isEmpty) {
      if (mounted) {
        await DialogUtils.showSimpleAlertDialog(
          context,
          loc.preferencesNoOpenVaultsTitle,
          loc.preferencesCloudNoOpenVaults('Dropbox'),
          routeAppend: 'dropboxNoVaults',
        );
      }
      return;
    }

    setState(() {
      _isSyncingDropbox = true;
      _dropboxSyncStatus = loc.preferencesCloudSyncing('Dropbox');
    });

    try {
      for (final opened in openedList) {
        final result = await KeyNestCloudSyncManager.instance.syncVault(
          provider: dropbox,
          source: opened.fileSource,
          openedFile: opened,
          kdbxBloc: kdbxBloc,
        );

        if (mounted) {
          setState(() {
            _dropboxSyncStatus = result.message;
          });
        }

        if (mounted) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  result.message ??
                      (result.isSuccess
                          ? loc.preferencesSyncCompleted
                          : loc.preferencesSyncFailed),
                ),
                backgroundColor: result.isSuccess ? null : KeyNestPalette.error,
                duration: const Duration(seconds: 3),
              ),
            );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _dropboxSyncStatus = loc.preferencesSyncError('$e');
        });
      }
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(loc.preferencesSyncFailedError('$e')),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSyncingDropbox = false;
        });
      }
    }
  }

  Future<void> _showDropboxBackupsSheet(
    BuildContext context,
    DropboxProvider dropbox,
  ) async {
    final loc = context.loc;
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();
    final backups = <DropboxBackupInfo>[];
    for (final opened in openedList) {
      final vBackups = await dropbox.stateStore.listBackups(
        opened.fileSource.uuid,
      );
      backups.addAll(vBackups);
    }
    if (backups.isEmpty && openedList.isNotEmpty) {
      backups.addAll(await dropbox.stateStore.listBackups('default'));
    }
    backups.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    if (!context.mounted) {
      return;
    }

    if (backups.isEmpty) {
      await DialogUtils.showSimpleAlertDialog(
        context,
        loc.preferencesNoBackupsTitle,
        loc.preferencesCloudNoBackups('Dropbox'),
        routeAppend: 'dropboxBackupsEmpty',
      );
      return;
    }

    await _showBackupsSheet(
      context,
      title: loc.preferencesCloudBackupsTitle('Dropbox'),
      backups: [
        for (final b in backups)
          (vaultId: b.vaultId, name: b.displayName, path: b.filePath),
      ],
      createSnapshot: (vaultId, bytes) => dropbox.stateStore.createBackup(
        vaultId: vaultId,
        currentVaultBytes: bytes,
      ),
    );
  }

  Future<void> _syncOpenVaults() async {
    if (_isSyncingVaults) {
      return;
    }
    final loc = context.loc;
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();

    if (openedList.isEmpty) {
      if (context.mounted) {
        await DialogUtils.showSimpleAlertDialog(
          context,
          loc.preferencesNoOpenVaultsTitle,
          loc.preferencesNoOpenVaultsToSync,
          routeAppend: 'syncNoVaults',
        );
      }
      return;
    }

    setState(() {
      _isSyncingVaults = true;
    });

    final results = <String>[];
    var successCount = 0;
    var errorCount = 0;

    try {
      for (final initialFile in openedList) {
        final openedFile = kdbxBloc.fileForKdbxFile(initialFile.kdbxFile);
        final vaultName = KeyNestVaultScope.cleanVaultName(
          kdbxBloc,
          openedFile.kdbxFile,
        );
        try {
          final hasMerged = await kdbxBloc.syncWithStorage(openedFile);
          results.add(
            hasMerged
                ? loc.preferencesSyncVaultMerged(vaultName)
                : loc.preferencesSyncVaultUpToDate(vaultName),
          );
          successCount++;
        } catch (e, stackTrace) {
          _logger.warning('Error syncing vault $vaultName', e, stackTrace);
          results.add(loc.preferencesSyncVaultError(vaultName, '$e'));
          errorCount++;
        }
      }

      kdbxBloc.clearEntryByUuidLookup();
    } finally {
      if (mounted) {
        setState(() {
          _isSyncingVaults = false;
        });

        if (context.mounted) {
          if (errorCount == 0) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(
                        KeyNestSymbols.checkCircleFilled,
                        color: KeyNestPalette.successDark,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          loc.preferencesSyncAllSuccess(
                            successCount,
                            results.join('\n'),
                          ),
                        ),
                      ),
                    ],
                  ),
                  duration: const Duration(milliseconds: 2500),
                ),
              );
          } else {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(
                        KeyNestSymbols.warning,
                        color: KeyNestPalette.warningDark,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          loc.preferencesSyncIssues(results.join('\n')),
                        ),
                      ),
                    ],
                  ),
                  duration: const Duration(milliseconds: 3000),
                ),
              );
          }
        }
      }
    }
  }

  Future<void> _showAutofillDiagnostics(BuildContext context) async {
    final diag = await AutofillService().getDiagnostics();
    final browsers = await AutofillService().getBrowserAutofillStatus();
    final openFiles = _kdbxBloc?.openedFilesKdbx ?? [];
    if (!context.mounted) {
      return;
    }

    final isKeyNestDefault = diag['isKeyNestDefault'] == true;
    final isEnabled =
        diag['hasEnabledAutofillServices'] == true || isKeyNestDefault;
    final sdkInt = diag['sdkInt'] ?? 'Android';
    final currentService = (diag['currentAutofillService'] as String? ?? '')
        .trim();

    await KeyNestBottomSheet.show<void>(
      context: context,
      builder: (ctx) => KeyNestBottomSheet(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const KeyNestPanelHeader(
              title: 'Autofill Diagnostics',
              icon: KeyNestSymbols.troubleshoot,
            ),
            const SizedBox(height: 16),
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                _buildDiagRow(
                  'Android API Level',
                  'API $sdkInt',
                  KeyNestSymbols.android,
                  KeyNestSemanticTone.neutral,
                ),
                _buildDiagRow(
                  'Autofill Framework Status',
                  isEnabled ? 'Active & Enabled' : 'Not Enabled in Settings',
                  isEnabled
                      ? KeyNestSymbols.checkCircleFilled
                      : KeyNestSymbols.warning,
                  isEnabled
                      ? KeyNestSemanticTone.success
                      : KeyNestSemanticTone.warning,
                ),
                _buildDiagRow(
                  'Default Provider',
                  isKeyNestDefault
                      ? 'KeyNest is Active Provider'
                      : (currentService.isEmpty || currentService == 'null'
                            ? 'No provider selected in Settings'
                            : 'Another app is default'),
                  isKeyNestDefault
                      ? KeyNestSymbols.verifiedUser
                      : KeyNestSymbols.info,
                  isKeyNestDefault
                      ? KeyNestSemanticTone.success
                      : KeyNestSemanticTone.warning,
                ),
                _buildDiagRow(
                  'Open Vaults',
                  '${openFiles.length} vault(s) unlocked for autofill',
                  KeyNestSymbols.lockOpen,
                  openFiles.isNotEmpty
                      ? KeyNestSemanticTone.success
                      : KeyNestSemanticTone.warning,
                ),
              ],
            ),
            if (browsers.isNotEmpty) ...[
              const SizedBox(height: 24),
              const KeyNestGroupTitle('Browser Integration'),
              KeyNestFieldGroup(
                margin: EdgeInsets.zero,
                children: [
                  for (final b in browsers)
                    _buildDiagRow(
                      b.label,
                      b.thirdPartyModeEnabled
                          ? '3rd-party autofill enabled'
                          : 'Requires toggle in browser settings',
                      b.thirdPartyModeEnabled
                          ? KeyNestSymbols.check
                          : KeyNestSymbols.browserNotSupported,
                      b.thirdPartyModeEnabled
                          ? KeyNestSemanticTone.success
                          : KeyNestSemanticTone.warning,
                    ),
                ],
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () async {
                Navigator.of(ctx).pop();
                await AutofillService().requestSetAutofillService();
                if (mounted) {
                  await _doInit();
                }
              },
              icon: const Icon(KeyNestSymbols.settings, size: 18),
              label: const Text('Open System Autofill Settings'),
            ),
          ],
        ),
      ),
    );
    if (mounted) {
      await _doInit();
    }
  }

  Widget _buildDiagRow(
    String label,
    String value,
    IconData icon,
    KeyNestSemanticTone tone,
  ) {
    return Builder(
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 22, color: tone.accent(context)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: KeyNestTokens.textSecondaryFor(
                          theme.brightness == Brightness.dark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class PreferencesOverflowMenuAction extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final kdbxBloc = context.read<KdbxBloc>();
    final supportsBiometricKeystore = useFuture(
      kdbxBloc.quickUnlockStorage.supportsBiometricKeyStore(),
      initialData: kdbxBloc.quickUnlockStorage.supportsBiometricKeystoreAlready,
    );
    return KeyNestPopupMenuButton<VoidCallback>(
      itemBuilder: (context) {
        return [
          if (supportsBiometricKeystore.data == true) ...[
            PopupMenuItem(
              value: () async {
                final confirmed = await DialogUtils.showConfirmDialog(
                  context: context,
                  params: ConfirmDialogParams(
                    title: loc.preferencesClearQuickUnlockConfirmTitle,
                    content: loc.preferencesClearQuickUnlockLocksVaults,
                    positiveButtonText: loc.clear,
                    destructive: true,
                  ),
                );
                if (!confirmed) {
                  return;
                }
                await kdbxBloc.closeAllFiles(clearQuickUnlock: true);
                if (!context.mounted) {
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(loc.clearQuickUnlockSuccess)),
                );
                await SelectFileScreen.navigate(context);
              },
              child: ListTile(
                leading: const Icon(KeyNestSymbols.fingerprint),
                title: Text(loc.clearQuickUnlock),
                subtitle: Text(loc.clearQuickUnlockSubtitle),
              ),
            ),
          ],
          if (kdbxBloc.openedFilesWithSources.isNotEmpty) ...[
            PopupMenuItem(
              value: () async {
                await keyNestLockVaults(context);
              },
              child: ListTile(
                leading: const Icon(KeyNestSymbols.lock),
                title: Text(loc.lockAllFiles),
              ),
            ),
          ],
        ];
      },
      onSelected: (value) => value(),
    );
  }
}

typedef _VaultBackup = ({String vaultId, String name, String path});
