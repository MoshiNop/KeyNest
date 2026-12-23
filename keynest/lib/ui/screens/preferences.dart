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
import 'package:keynest/ui/screens/locked_screen.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/screens/master_password_change.dart';
import 'package:keynest/ui/screens/password_generator.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/ui/widgets/keynest_cloud_connect_modal.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/dialog_utils.dart';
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
              tooltip: 'Close',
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
          header: 'Security',
          headerIcon: KeyNestSymbols.security,
          children: [
            KeyNestSettingsTile(
              title: 'Change Master Password',
              subtitle: 'Update master password for open vaults',
              icon: KeyNestSymbols.password,
              onTap: () {
                Navigator.of(context).push(
                  MasterPasswordChangeScreen.route(),
                );
              },
            ),
            KeyNestSettingsTile(
              title: loc.lockAllFiles,
              subtitle: 'Instantly lock and secure all open vaults',
              icon: KeyNestSymbols.lock,
              trailing: const SizedBox.shrink(),
              onTap: () async {
                final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
                if (kdbxBloc.openedFilesWithSources.isNotEmpty) {
                  await kdbxBloc.closeAllFiles(clearQuickUnlock: false);
                  if (context.mounted) {
                    await Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushAndRemoveUntil(LockedScreen.route(), (_) => false);
                  }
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
                    content:
                        'Are you sure you want to clear Quick Unlock credentials and close all open vaults?',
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
                subtitle: 'Disabled by default for security',
                icon: KeyNestSymbols.cameraAlt,
                trailing: Switch(
                  value: !appData.secureWindowOrDefault,
                  onChanged: (value) {
                    final secureEnabled = !value;
                    _appDataBloc.update(
                      (builder, data) => builder.secureWindow = secureEnabled,
                    );
                    const MethodChannel('app.keynest/misc').invokeMethod<void>(
                      'setSecureWindow',
                      {'enabled': secureEnabled},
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
          header: 'Vault & Storage',
          hue: KeyNestHue.teal,
          headerIcon: KeyNestSymbols.folderOpen,
          children: [
            KeyNestSettingsTile(
              title: 'Manage Vaults & Folders',
              subtitle:
                  '${_kdbxBloc?.openedFiles.length ?? 0} active vault(s) • Organize hierarchy',
              icon: KeyNestSymbols.folderOpen,
              onTap: () {
                Navigator.of(context).push(KeyNestVaultManagerScreen.route());
              },
            ),
          ],
        ),

        // Dedicated Vault Merge Settings
        KeyNestSettingsGroup(
          header: 'Vault Merge',
          hue: KeyNestHue.teal,
          headerIcon: KeyNestSymbols.mergeType,
          children: [
            KeyNestSettingsTile(
              title: 'Merge KDBX Vaults',
              subtitle:
                  'Combine entries and folder hierarchies from multiple open vaults',
              icon: KeyNestSymbols.mergeType,
              onTap: () {
                Navigator.of(context).push(KeyNestMergeVaultsScreen.route());
              },
            ),
          ],
        ),

        // Cloud Storage Services
        KeyNestSettingsGroup(
          header: 'Your Own Cloud',
          hue: KeyNestHue.green,
          headerIcon: KeyNestSymbols.cloud,
          children: [
            _buildCloudProviderTile(
              provider: cloudStorageBloc.availableCloudStorage.firstWhereOrNull(
                (p) => p is GoogleDriveProvider,
              ),
              name: 'Google Drive',
              subtitle: 'Sync vault databases seamlessly with Google Drive',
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
              subtitle: 'Connect and synchronize with your Dropbox account',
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
              subtitle: 'Connect Nextcloud, ownCloud, or custom WebDAV server',
              icon: FontAwesomeIcons.server,
            ),
            KeyNestSettingsTile(
              title: 'Sync Open Vaults Now',
              subtitle: _isSyncingVaults
                  ? 'Synchronizing open vaults with storage, please wait…'
                  : 'Force sync remote cloud storage with local cache',
              icon: KeyNestSymbols.sync,
              isBusy: _isSyncingVaults,
              onTap: _isSyncingVaults ? null : _syncOpenVaults,
            ),
          ],
        ),

        // Security & Auto-Lock Settings
        KeyNestSettingsGroup(
          header: 'Security & Auto-Lock',
          hue: KeyNestHue.indigo,
          headerIcon: KeyNestSymbols.lockClock,
          children: [
            Builder(
              builder: (tileCtx) => KeyNestSettingsTile(
                title: 'Auto-Lock Vault',
                subtitle:
                    'Timeout: ${_autoLockLabel(SecuritySettingsStore.instance.autoLockSeconds)}',
                icon: KeyNestSymbols.timer,
                trailing: const KeyNestTileChevron(
                  icon: KeyNestSymbols.unfoldMore,
                ),
                onTap: () => _showAutoLockPicker(tileCtx),
              ),
            ),
            Builder(
              builder: (tileCtx) => KeyNestSettingsTile(
                title: 'Clipboard Auto-Clear',
                subtitle:
                    'Clear copied secrets after: ${_clipboardClearLabel(SecuritySettingsStore.instance.clipboardClearSeconds)}',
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
          header: 'Data',
          hue: KeyNestHue.amber,
          headerIcon: KeyNestSymbols.dns,
          children: [
            KeyNestSettingsTile(
              title: 'Import & Export',
              subtitle:
                  'Export KDBX, CSV, JSON • Import Bitwarden, LastPass, CSV',
              icon: KeyNestSymbols.swapVert,
              onTap: () {
                Navigator.of(context).push(KeyNestImportExportScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: 'Vault Health Overview',
              subtitle:
                  'Check weak passwords, duplicates, 2FA, and card expiry',
              icon: KeyNestSymbols.healthAndSafety,
              onTap: () {
                Navigator.of(context).push(KeyNestVaultHealthScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: 'Find & Clean Duplicates',
              subtitle: 'Scan for matching logins, websites, and usernames',
              icon: KeyNestSymbols.copyAll,
              onTap: () {
                Navigator.of(context).push(KeyNestDuplicatesScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: 'Manage Categories',
              subtitle: 'Custom labels, colors, and organization',
              icon: KeyNestSymbols.category,
              onTap: () {
                Navigator.of(
                  context,
                ).push(KeyNestManageCategoriesScreen.route());
              },
            ),
            KeyNestSettingsTile(
              title: 'Recently Deleted',
              subtitle: 'Recycle bin • Restore or purge items',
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
          header: 'Tools',
          hue: KeyNestHue.coral,
          headerIcon: KeyNestSymbols.buildCircle,
          children: [
            KeyNestSettingsTile(
              title: loc.generatePassword,
              subtitle: 'Generate strong passwords and passphrases',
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
          header: 'Appearance',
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
            KeyNestSettingsTile(
              title: 'Fetch website icons',
              subtitle:
                  'When enabled, requests website icons from external services (Google, DuckDuckGo) using domain names in the ${commonFields.url.displayName} field.',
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
            ValueSelectorTile(
              icon: KeyNestSymbols.viewList,
              title: loc.preferenceVisualDensity,
              onChanged: (value) {
                _appDataBloc.update(
                  (builder, data) => builder.themeVisualDensity = value,
                );
                _analytics.events.trackPreferences(
                  setting: 'themeVisualDensity',
                  to: '$value',
                );
              },
              value: appData.themeVisualDensity,
              minValue: -4,
              maxValue: 4,
              steps: 16,
            ),
            ValueSelectorTile(
              icon: KeyNestSymbols.textFields,
              title: loc.preferenceTextScaleFactor,
              onChanged: (value) {
                _appDataBloc.update(
                  (builder, data) => builder.themeFontSizeFactor = value,
                );
                _analytics.events.trackPreferences(
                  setting: 'themeFontSizeFactor',
                  to: '$value',
                );
              },
              value: appData.themeFontSizeFactor,
              minValue: 0.5,
              maxValue: 2,
              valueForNull: 1,
              steps: 15,
            ),
          ],
        ),

        // About KeyNest
        KeyNestSettingsGroup(
          header: 'About',
          hue: KeyNestHue.neutral,
          headerIcon: KeyNestSymbols.info,
          children: [
            KeyNestSettingsTile(
              title: 'KeyNest Password Manager',
              subtitle: 'Help, About, and Contact • v1.0.1',
              icon: KeyNestSymbols.shield,
              onTap: () => KeyNestSupportService.openAbout(context),
            ),
          ],
        ),
      ],
    );
  }

  String _autoLockLabel(int seconds) {
    if (seconds == 0) {
      return 'Immediate on background';
    }
    if (seconds == 60) {
      return '1 minute';
    }
    if (seconds == 300) {
      return '5 minutes';
    }
    if (seconds == 900) {
      return '15 minutes';
    }
    if (seconds < 0) {
      return 'Never';
    }
    return '${seconds ~/ 60} minutes';
  }

  String _clipboardClearLabel(int seconds) {
    if (seconds < 0) {
      return 'Never';
    }
    return '$seconds seconds';
  }

  void _showAutoLockPicker(BuildContext context) {
    final current = SecuritySettingsStore.instance.autoLockSeconds;
    final options = <int, String>{
      0: 'Immediate on background',
      60: '1 minute',
      300: '5 minutes (Recommended)',
      900: '15 minutes',
      -1: 'Never (Not Recommended)',
    };

    _showChoice(
      context,
      title: 'Auto-Lock Vault',
      message: 'Lock database when KeyNest is sent to background.',
      icon: KeyNestSymbols.timer,
      options: options,
      current: current,
      onSelected: (value) =>
          SecuritySettingsStore.instance.save(autoLockSeconds: value),
    );
  }

  void _showClipboardClearPicker(BuildContext context) {
    final current = SecuritySettingsStore.instance.clipboardClearSeconds;
    final options = <int, String>{
      30: '30 seconds (Recommended)',
      60: '60 seconds',
      90: '90 seconds',
      -1: 'Never',
    };

    _showChoice(
      context,
      title: 'Clipboard Auto-Clear',
      message:
          'Automatically wipe sensitive credentials from the clipboard after copying.',
      icon: KeyNestSymbols.contentPasteOff,
      options: options,
      current: current,
      onSelected: (value) =>
          SecuritySettingsStore.instance.save(clipboardClearSeconds: value),
    );
  }

  /// Lets the user pick one of [options]: in a popover over the row on a
  /// desktop, in a sheet on a phone.
  void _showChoice(
    BuildContext context, {
    required String title,
    required String message,
    required IconData icon,
    required Map<int, String> options,
    required int current,
    required Future<void> Function(int value) onSelected,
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
            const KeyNestStatusLine(
              'Connected',
              icon: KeyNestSymbols.checkCircleFilled,
              tone: KeyNestSemanticTone.success,
            ),
        ],
      ),
      subtitle: isAuthed ? 'Connected and ready to sync' : subtitle,
      icon: icon,
      hasIconButtonAtEnd: isAuthed,
      action: isAuthed
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                KeyNestRowAction(
                  tooltip: 'Configure $name',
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
                  tooltip: 'Disconnect $name',
                  size: keyNestRowActionSize,
                  icon: KeyNestSymbols.linkOff,
                  onPressed: () async {
                    final confirmed = await DialogUtils.showConfirmDialog(
                      context: context,
                      params: ConfirmDialogParams(
                        title: 'Disconnect $name',
                        content:
                            'Are you sure you want to disconnect $name? Your local vault files will not be deleted.',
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
                              'Disconnected from $name. Your local vault was not deleted.',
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
                        content: Text('Connected to $name successfully!'),
                        duration: const Duration(milliseconds: 1800),
                      ),
                    );
                }
              },
              child: const Text('Connect'),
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
                  content: Text('Connected to $name successfully!'),
                  duration: const Duration(milliseconds: 1800),
                ),
              );
          }
        }
      },
    );
  }

  Widget _buildGoogleDriveSyncTile(GoogleDriveProvider google) {
    return KeyNestSettingsTile(
      title: 'Sync Vault with Google Drive',
      subtitle: _googleDriveSyncStatus ?? 'Tap to synchronize open vault now',
      icon: KeyNestSymbols.cloudSync,
      isBusy: _isSyncingGoogleDrive,
      action: _isSyncingGoogleDrive
          ? null
          : FilledButton.tonal(
              style: keyNestRowButton(context),
              onPressed: () => _syncGoogleDrive(google),
              child: const Text('Sync Now'),
            ),
      onTap: _isSyncingGoogleDrive ? null : () => _syncGoogleDrive(google),
    );
  }

  Widget _buildGoogleDriveRestoreTile(GoogleDriveProvider google) {
    return KeyNestSettingsTile(
      title: 'Restore from Google Drive Backup',
      subtitle: 'View and restore from the last 5 automatic pre-sync backups',
      icon: KeyNestSymbols.history,
      onTap: () => _showGoogleDriveBackupsSheet(context, google),
    );
  }

  Future<void> _syncGoogleDrive(GoogleDriveProvider google) async {
    if (_isSyncingGoogleDrive) {
      return;
    }
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();
    if (openedList.isEmpty) {
      if (mounted) {
        await DialogUtils.showSimpleAlertDialog(
          context,
          'No Open Vaults',
          'Please unlock or open your vault first before synchronizing with Google Drive.',
          routeAppend: 'gdriveNoVaults',
        );
      }
      return;
    }

    setState(() {
      _isSyncingGoogleDrive = true;
      _googleDriveSyncStatus = 'Synchronizing with Google Drive...';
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
                      (result.isSuccess ? 'Sync completed.' : 'Sync failed.'),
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
          _googleDriveSyncStatus = 'Sync error: $e';
        });
      }
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text('Sync failed: $e'),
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
              message: 'A snapshot is saved automatically before each sync.',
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
                      null => 'Open its vault to restore it',
                    },
                    action: vaultOf(b) == null
                        ? null
                        : FilledButton.tonal(
                            style: keyNestRowButton(sheetContext),
                            onPressed: () => Navigator.of(sheetContext).pop(b),
                            child: const Text('Restore'),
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
        title: 'Restore Backup',
        content:
            'Everything in "$name" will be replaced with the contents of '
            '${backup.name}. The current state is kept as a new backup.',
        positiveButtonText: 'Restore',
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
          SnackBar(content: Text('"$name" was restored from the backup')),
        );
    } catch (e, stackTrace) {
      _logger.warning('Restoring a backup failed', e, stackTrace);
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              'Nothing was changed. '
              '${e is StateError ? e.message : 'The backup could not be restored: $e'}',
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
        'No Backups Available',
        'No local backups have been created yet. Backups are created automatically before every Google Drive sync (keeping the last 5).',
        routeAppend: 'gdriveBackupsEmpty',
      );
      return;
    }

    await _showBackupsSheet(
      context,
      title: 'Google Drive Backups (Last 5)',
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
    return KeyNestSettingsTile(
      title: 'Sync Vault with Dropbox',
      subtitle: _dropboxSyncStatus ?? 'Tap to synchronize open vault now',
      icon: KeyNestSymbols.cloudSync,
      isBusy: _isSyncingDropbox,
      action: _isSyncingDropbox
          ? null
          : FilledButton.tonal(
              style: keyNestRowButton(context),
              onPressed: () => _syncDropbox(dropbox),
              child: const Text('Sync Now'),
            ),
      onTap: _isSyncingDropbox ? null : () => _syncDropbox(dropbox),
    );
  }

  Widget _buildDropboxRestoreTile(DropboxProvider dropbox) {
    return KeyNestSettingsTile(
      title: 'Restore from Dropbox Backup',
      subtitle: 'View and restore from the last 5 automatic pre-sync backups',
      icon: KeyNestSymbols.history,
      onTap: () => _showDropboxBackupsSheet(context, dropbox),
    );
  }

  Future<void> _syncDropbox(DropboxProvider dropbox) async {
    if (_isSyncingDropbox) {
      return;
    }
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();
    if (openedList.isEmpty) {
      if (mounted) {
        await DialogUtils.showSimpleAlertDialog(
          context,
          'No Open Vaults',
          'Please unlock or open your vault first before synchronizing with Dropbox.',
          routeAppend: 'dropboxNoVaults',
        );
      }
      return;
    }

    setState(() {
      _isSyncingDropbox = true;
      _dropboxSyncStatus = 'Synchronizing with Dropbox...';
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
                      (result.isSuccess ? 'Sync completed.' : 'Sync failed.'),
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
          _dropboxSyncStatus = 'Sync error: $e';
        });
      }
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text('Sync failed: $e'),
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
        'No Backups Available',
        'No local backups have been created yet. Backups are created automatically before every Dropbox sync (keeping the last 5).',
        routeAppend: 'dropboxBackupsEmpty',
      );
      return;
    }

    await _showBackupsSheet(
      context,
      title: 'Dropbox Backups (Last 5)',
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
    final kdbxBloc = _kdbxBloc ?? context.read<KdbxBloc>();
    final openedList = kdbxBloc.openedFiles.values.toList();

    if (openedList.isEmpty) {
      if (context.mounted) {
        await DialogUtils.showSimpleAlertDialog(
          context,
          'No Open Vaults',
          'There are no vaults currently unlocked or open to synchronize. Please open or unlock your database first, then use this option to sync.',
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
                ? '$vaultName: Merged updates from storage'
                : '$vaultName: Up to date',
          );
          successCount++;
        } catch (e, stackTrace) {
          _logger.warning('Error syncing vault $vaultName', e, stackTrace);
          results.add('$vaultName: Error ($e)');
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
                          'All open vaults ($successCount) synchronized successfully!\n${results.join('\n')}',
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
                          'Sync completed with issues:\n${results.join('\n')}',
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

class ValueSelectorTile extends StatelessWidget {
  const ValueSelectorTile({
    super.key,
    required this.value,
    required this.minValue,
    required this.maxValue,
    required this.steps,
    required this.onChanged,
    required this.icon,
    required this.title,
    this.valueForNull = 0,
  });

  final IconData icon;
  final String title;
  final double? value;
  final double valueForNull;
  final double minValue;
  final double maxValue;
  final int steps;
  final void Function(double? value) onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);
    return KeyNestSettingsTile(
      icon: icon,
      title: title,
      actionWidth: 200,
      hasIconButtonAtEnd: true,
      action: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: BoxConstraints.tightFor(
              width: keyNestRowActionSize,
              height: keyNestRowActionSize,
            ),
            icon: Icon(
              KeyNestSymbols.doNotDisturbOn,
              size: 22,
              semanticLabel: loc.decreaseValue,
            ),
            onPressed: () => _updateValue(-1),
          ),
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 48),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value == null
                      ? loc.preferenceDefault
                      : value!.toStringAsFixed(2),
                  style: theme.textTheme.labelMedium,
                ),
              ),
            ),
          ),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: BoxConstraints.tightFor(
              width: keyNestRowActionSize,
              height: keyNestRowActionSize,
            ),
            icon: Icon(
              KeyNestSymbols.addCircle,
              size: 22,
              semanticLabel: loc.increaseValue,
            ),
            onPressed: () => _updateValue(1),
          ),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: BoxConstraints.tightFor(
              width: keyNestRowActionSize,
              height: keyNestRowActionSize,
            ),
            icon: Icon(
              KeyNestSymbols.restore,
              size: 20,
              semanticLabel: loc.resetValue,
            ),
            onPressed: () => onChanged(null),
          ),
        ],
      ),
    );
  }

  void _updateValue(int stepDirection) {
    final v = value ?? valueForNull;
    final valueStep = (maxValue - minValue) / steps;
    final newValue = (v + valueStep * stepDirection)
        .clamp(minValue, maxValue)
        .toDouble();
    if (value != newValue) {
      onChanged(newValue);
    }
  }
}

class SliderSelector extends StatefulWidget {
  const SliderSelector({
    super.key,
    required this.initialValue,
    required this.minValue,
    required this.maxValue,
    required this.steps,
    required this.onChanged,
  });

  final double initialValue;
  final double minValue;
  final double maxValue;
  final int steps;
  final void Function(double value) onChanged;

  @override
  _SliderSelectorState createState() => _SliderSelectorState();
}

class _SliderSelectorState extends State<SliderSelector> {
  late double _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: _value,
      min: widget.minValue,
      max: widget.maxValue,
      divisions: widget.steps,
      onChanged: (value) {
        setState(() {
          _value = value;
          widget.onChanged(value);
        });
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
                    title: '${loc.clearQuickUnlock}?',
                    content:
                        'All vaults are locked, and you will need the master password to open them again.',
                    positiveButtonText: 'Clear',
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
                await kdbxBloc.closeAllFiles(clearQuickUnlock: false);
                if (!context.mounted) {
                  return;
                }
                await Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushAndRemoveUntil(LockedScreen.route(), (_) => false);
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
