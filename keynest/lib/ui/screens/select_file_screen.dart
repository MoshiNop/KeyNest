// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:io' as io;
import 'dart:typed_data';

import 'package:autofill_service/autofill_service.dart';
import 'package:biometric_storage/biometric_storage.dart';
import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:filesystem_picker/filesystem_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_async_utils/flutter_async_utils.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/deps.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/bloc/kdbx/file_source_ui.dart';
import 'package:keynest/bloc/kdbx/file_source_web_none.dart'
    if (dart.library.js) 'package:keynest/bloc/kdbx/file_source_web.dart'
    if (dart.library.html) 'package:keynest/bloc/kdbx/file_source_web.dart'
    if (dart.library.js_interop) 'package:keynest/bloc/kdbx/file_source_web.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/cloud_storage_ui.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_provider.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_sync_state.dart';
import 'package:keynest/cloud_storage/google_drive/google_drive_provider.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_state.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/autofill_resume_helper.dart';
import 'package:keynest/services/key_file_store.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/app_bar_menu.dart';
import 'package:keynest/ui/screens/create_file.dart';
import 'package:keynest/ui/screens/keynest_cloud_vault_browser_screen.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/widgets/keynest_cloud_connect_modal.dart';
import 'package:keynest/ui/widgets/keynest_desktop_key_file_dialog.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/keynest_progress_indicator.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/ui/widgets/link_button.dart';
import 'package:keynest/ui/widgets/password_input_field.dart';
import 'package:keynest/ui/widgets/primary_button.dart';
import 'package:keynest/utils/biometric_lifecycle_tracker.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/format_utils.dart';
import 'package:keynest/utils/key_file_handler.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:macos_secure_bookmarks/macos_secure_bookmarks.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';

final _logger = Logger('keynest.select_file_screen');

class SelectFileScreen extends StatelessWidget {
  const SelectFileScreen({super.key, this.skipQuickUnlock = false});

  static Route<Object> route({bool skipQuickUnlock = false}) =>
      MaterialPageRoute(
        settings: const RouteSettings(name: '/selectFile'),
        builder: (context) => SelectFileScreen(
          skipQuickUnlock: skipQuickUnlock,
        ),
      );

  static Future<void> navigate(
    BuildContext context, {
    bool skipQuickUnlock = false,
  }) =>
      Navigator.of(
        context,
        rootNavigator: true,
      ).pushAndRemoveUntil(
        SelectFileScreen.route(skipQuickUnlock: skipQuickUnlock),
        (_) => false,
      );

  static bool isValidKdbxHeader(Uint8List bytes) {
    if (bytes.length < 8) {
      return false;
    }
    final b = ByteData.sublistView(bytes);
    final sig1 = b.getUint32(0, Endian.little);
    final sig2 = b.getUint32(4, Endian.little);
    return (sig1 == 0x9AA2D903 &&
            (sig2 == 0xB54BFB67 || sig2 == 0xB54BFB66 || sig2 == 0xB54BFB65)) ||
        (sig1 == 0x9AA2D9A5 && sig2 == 0x354B4156);
  }

  final bool skipQuickUnlock;

  @override
  Widget build(BuildContext context) {
    final cloudBloc = context.watch<Deps>().cloudStorageBloc;
    final loc = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.selectKeepassFile),
        actions: <Widget>[
          AppBarMenu.createOverflowMenuButton(
            context,
            isOnOpenFileScreen: true,
          ),
        ],
      ),
      body: ChangeNotifierProvider<CloudStorageBloc>.value(
        value: cloudBloc,
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: SelectFileWidget(
            skipQuickUnlock: skipQuickUnlock,
          ),
        ),
      ),
    );
  }
}

class ProgressOverlay extends StatelessWidget {
  const ProgressOverlay({super.key, required this.child, this.task});

  final FutureTask? task;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final task = this.task;

    return Stack(
      children: <Widget>[
        child,
        Positioned.fill(
          child: AnimatedCrossFade(
            firstChild: task == null
                ? Container()
                : Container(
                    color: Colors.black.withValues(
                      alpha: theme.brightness == Brightness.dark ? 0.5 : 0.25,
                    ),
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: theme.dialogTheme.backgroundColor,
                          borderRadius: BorderRadius.circular(
                            KeyNestTokens.radiusDialog,
                          ),
                        ),
                        padding: const EdgeInsets.all(32),
                        child: ValueListenableBuilder<FutureTask>(
                          valueListenable: task,
                          builder: (context, value, child) {
                            _logger.fine(
                              'Generating progress dialog'
                              ' with label ${value.progressLabel}',
                            );
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const KeyNestLoader(),
                                ...?(value.progressLabel == null
                                    ? null
                                    : [
                                        const SizedBox(height: 20),
                                        Text(
                                          value.progressLabel!,
                                          textAlign: TextAlign.center,
                                          style: theme.textTheme.titleSmall,
                                        ),
                                      ]),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
            secondChild: Container(),
            crossFadeState: task != null
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            duration: const Duration(milliseconds: 200),
          ),
        ),
      ],
    );
  }
}

class SelectFileWidget extends StatefulWidget {
  const SelectFileWidget({
    super.key,
    this.skipQuickUnlock = false,
  });

  final bool skipQuickUnlock;

  @override
  _SelectFileWidgetState createState() => _SelectFileWidgetState();
}

class _SelectFileWidgetState extends State<SelectFileWidget>
    with FutureTaskStateMixin {
  bool _quickUnlockAttempted = false;
  bool _showLinuxAppArmorMessage = false;
  @NonNls
  static const _linuxAppArmorCommand =
      'snap connect keynest:password-manager-service';
  int counter = 0;

  /// The recent-files list [_missingRecentFilePaths] was computed for.
  Object? _recentFilesChecked;

  /// Paths of recent local vaults which no longer exist on disk. Empty until
  /// the asynchronous check is done, so a vault counts as present until
  /// proven otherwise and nothing flashes as "missing".
  Set<String> _missingRecentFilePaths = const <String>{};

  /// Looks for the recent local vaults on disk off the build path; `build`
  /// used to hit the file system synchronously for each of them.
  Future<void> _refreshMissingRecentFiles(Iterable<OpenedFile> files) async {
    final missing = <String>{};
    for (final f in files) {
      if (f.sourceType != OpenedFilesSourceType.Local ||
          f.filePickerIdentifier != null) {
        continue;
      }
      try {
        // the synchronous variant would block the UI isolate.
        // ignore: avoid_slow_async_io
        if (!await FileSourceLocal.localFile(f.sourcePath).exists()) {
          missing.add(f.sourcePath);
        }
      } catch (_) {
        missing.add(f.sourcePath);
      }
    }
    if (!mounted ||
        (missing.length == _missingRecentFilePaths.length &&
            missing.containsAll(_missingRecentFilePaths))) {
      return;
    }
    setState(() {
      _missingRecentFilePaths = missing;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _logger.finer('didChangeDependencies ${widget.skipQuickUnlock}');
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (!widget.skipQuickUnlock) {
        _checkQuickUnlock();
      }
    });
    _linuxAppArmorCheck();
  }

  Future<bool> _linuxAppArmorCheck() async {
    if (!KeyNestPlatform.isLinux) {
      return true;
    }
    final isError = await BiometricStorage().linuxCheckAppArmorError();
    if (mounted && isError != _showLinuxAppArmorMessage) {
      setState(() {
        _showLinuxAppArmorMessage = isError;
      });
    }
    return !isError;
  }

  @override
  void didUpdateWidget(covariant SelectFileWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _logger.finer('didUpdateWidget --- ${oldWidget != widget}');
    if (oldWidget != widget && !widget.skipQuickUnlock) {
      _checkQuickUnlock();
    }
  }

  Future<void> _checkQuickUnlock() {
    final loc = AppLocalizations.of(context);
    return asyncRunTask((progress) async {
      if (_quickUnlockAttempted) {
        _logger.fine('_checkQuickUnlock already did quick unlock. skipping.');
        return;
      }
      _quickUnlockAttempted = true;
      final appDataBloc = Provider.of<AppDataBloc>(context, listen: false);
      final appData =
          appDataBloc.store.cachedValue ?? await appDataBloc.store.load();
      if (appData.previousFiles.isEmpty) {
        _logger.fine(
          'No previous files in AppData. Not attempting quick unlock.',
        );
        return;
      }
      progress.progressLabel = loc.quickUnlockingFiles;
      final kdbxBloc = Provider.of<KdbxBloc>(context, listen: false);
      if (kdbxBloc.openedFilesWithSources.isNotEmpty) {
        _logger.fine(
          'We already have files open. Not attempting quick unlock.',
        );
        return;
      }
      _logger.finer(
        'opening quick unlock. ${++counter} $_quickUnlockAttempted $mounted',
      );
      final opened = await kdbxBloc.reopenQuickUnlock(loc, progress);
      _logger.info(
        'opened $opened files with quick unlock. ${kdbxBloc.openedFilesKdbx.isNotEmpty}',
      );
      if (opened > 0 && kdbxBloc.openedFilesKdbx.isNotEmpty) {
        _logger.finer('Pushing main app scaffold. (mounted: $mounted)');
        unawaited(
          Navigator.of(context).pushReplacement(MainAppScaffold.route()),
        );
      }
    }, label: loc.quickUnlockingFiles);
  }

  @override
  Widget build(BuildContext context) {
    final appData = Provider.of<AppData>(context);
    if (!identical(appData.previousFiles, _recentFilesChecked)) {
      _recentFilesChecked = appData.previousFiles;
      unawaited(_refreshMissingRecentFiles(appData.previousFiles));
    }
    final appDataBloc = Provider.of<AppDataBloc>(context);
    final cloudStorageBloc = Provider.of<CloudStorageBloc>(context);
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ProgressOverlay(
      task: task,
      child: Container(
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              ...?(_showLinuxAppArmorMessage
                  ? [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                          child: KeyNestNotice(
                            message: loc.linuxAppArmorWarning,
                            tone: KeyNestSemanticTone.error,
                            isOnPane: true,
                          ),
                        ),
                      ),
                      LinkButton(
                        icon: const Icon(KeyNestSymbols.contentCopy),
                        onPressed: () async {
                          await Clipboard.setData(
                            const ClipboardData(text: _linuxAppArmorCommand),
                          );
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(loc.copiedToClipboard),
                              ),
                            );
                          await _linuxAppArmorCheck();
                        },
                        child: const Text(
                          _linuxAppArmorCommand,
                          style: TextStyle(
                            fontFamily: KeyNestTheme.monoFontFamily,
                          ),
                          maxLines: null,
                        ),
                      ),
                    ]
                  : null),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  children: [
                    KeyNestEntrance(
                      child: Image.asset(
                        'assets/images/logo_icon.png',
                        width: 80,
                        height: 80,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'KeyNest',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Open a KeePass (.kdbx) vault or create a new one.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: KeyNestTokens.textSecondaryFor(
                          theme.brightness == Brightness.dark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  const gap = SizedBox(width: 24, height: 24);
                  final local = _buildLocalSources(context);
                  final cloud = _buildCloudSources(context, cloudStorageBloc);
                  final recent = _buildRecentVaults(
                    context,
                    appData,
                    appDataBloc,
                    cloudStorageBloc,
                  );
                  if (constraints.maxWidth < _twoColumnWidth) {
                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              local,
                              gap,
                              if (cloud != null) ...[cloud, gap],
                              recent,
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 880),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [local, gap, recent],
                              ),
                            ),
                            if (cloud != null) ...[
                              gap,
                              Expanded(child: cloud),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  static const _twoColumnWidth = 840.0;

  Widget _buildLocalSources(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return KeyNestFieldGroup(
      title: KeyNestPlatform.isDesktopOrWeb
          ? 'On this computer'
          : 'On this device',
      margin: EdgeInsets.zero,
      children: [
        KeyNestSettingsTile(
          icon: KeyNestSymbols.folderOpen,
          title: loc.openLocalFile,
          subtitle: KeyNestPlatform.isDesktopOrWeb
              ? 'A .kdbx file on this computer'
              : 'A .kdbx file from phone storage or documents',
          onTap: () => _openLocalOrInternalFile(context),
        ),
        KeyNestSettingsTile(
          icon: KeyNestSymbols.add,
          title: loc.createNewFile,
          subtitle: KeyNestPlatform.isDesktopOrWeb
              ? 'A new encrypted database on your computer'
              : 'A new encrypted database on your device',
          onTap: () => Navigator.of(context).push(CreateFile.route()),
        ),
      ],
    );
  }

  /// Null if this build has no cloud storage.
  Widget? _buildCloudSources(
    BuildContext context,
    CloudStorageBloc cloudStorageBloc,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final providers = cloudStorageBloc.availableCloudStorage;
    if (providers.isEmpty) {
      return null;
    }
    return KeyNestFieldGroup(
      title: 'Cloud storage',
      margin: EdgeInsets.zero,
      children: [
        for (final cs in providers)
          KeyNestSettingsTile(
            icon: cs.displayIcon.iconData.widget(
              size: 18,
              color: switch (cs.displayIcon) {
                FileSourceIcon.dropbox => KeyNestTokens.dropbox,
                FileSourceIcon.googleDrive => KeyNestTokens.googleDrive,
                FileSourceIcon.webDav => KeyNestTokens.webDav,
                _ => KeyNestTokens.textSecondaryFor(isDark),
              },
            ),
            iconBgColor: KeyNestTokens.hover(isDark),
            title: cs.displayName,
            onTap: () => _loadFromCloudStorage(context, cs),
          ),
      ],
    );
  }

  Widget _buildRecentVaults(
    BuildContext context,
    AppData appData,
    AppDataBloc appDataBloc,
    CloudStorageBloc cloudStorageBloc,
  ) {
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final validFiles = appData.previousFiles.reversed
        .where((f) {
          if (f.sourceType == OpenedFilesSourceType.Local) {
            if (f.filePickerIdentifier != null) {
              return true;
            }
            return !_missingRecentFilePaths.contains(f.sourcePath);
          }
          return true;
        })
        .take(5)
        .toList();
    return KeyNestFieldGroup(
      title: 'Recent vaults',
      margin: EdgeInsets.zero,
      children: [
        if (validFiles.isEmpty)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              loc.noFilesHaveBeenOpenYet,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: KeyNestTokens.textSecondaryFor(
                  theme.brightness == Brightness.dark,
                ),
              ),
            ),
          ),
        for (final f in validFiles)
          _buildRecentVault(context, f, appDataBloc, cloudStorageBloc),
      ],
    );
  }

  Widget _buildRecentVault(
    BuildContext context,
    OpenedFile f,
    AppDataBloc appDataBloc,
    CloudStorageBloc cloudStorageBloc,
  ) {
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final source = f.toFileSource(cloudStorageBloc);
    return OpenedFileTile(
      openedFile: source,
      color: f.color,
      onPressed: () => _loadAndGoToCredentials(source),
      onLongPressed: () {
        KeyNestBottomSheet.show<void>(
          context: context,
          builder: (ctx) => KeyNestBottomSheet(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
                  child: Text(
                    source.displayName,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                KeyNestFieldGroup(
                  margin: EdgeInsets.zero,
                  children: [
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.doNotDisturbOn,
                      iconColor: theme.colorScheme.error,
                      title: loc.removerecentfile,
                      trailing: const SizedBox.shrink(),
                      onTap: () async {
                        await appDataBloc.update((builder, data) {
                          builder.previousFiles.remove(f);
                        });
                        KeyNestVaultScope.instance
                          ..clearVaultFromAllTabs(f.uuid)
                          ..clearVaultFromAllTabs(f.name)
                          ..clearVaultFromAllTabs(f.sourcePath);
                        unawaited(
                          DropboxSyncStateStore().clearVaultSyncState(f.uuid),
                        );
                        unawaited(
                          GoogleDriveSyncStateStore().clearVaultSyncState(
                            f.uuid,
                          ),
                        );
                        Navigator.of(ctx).pop();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _loadFromCloudStorage(
    BuildContext context,
    CloudStorageProvider cs,
  ) async {
    if (!cs.isAuthenticated) {
      final connected = await KeyNestCloudConnectModal.show(context, cs);
      if (connected != true || !mounted) {
        return;
      }
      setState(() {});
    }
    if (cs is GoogleDriveProvider || cs is DropboxProvider) {
      await Navigator.of(
        context,
      ).push(KeyNestCloudVaultBrowserScreen.route(cs));
      return;
    }
    final source = await Navigator.of(
      context,
    ).push(CloudStorageSelector.route(cs, CloudStorageOpenConfig()));
    if (source != null && mounted) {
      await Navigator.of(
        context,
      ).push(CredentialsScreen.route(source.fileSource));
    }
  }

  Future<void> _openLocalOrInternalFile(BuildContext context) async {
    if (!KeyNestPlatform.isWeb) {
      await showModalBottomSheet<void>(
        context: context,
        routeSettings: const RouteSettings(name: '/openfileLocal/chooser'),
        // Not the context of the sheet, which is closed by then.
        builder: (_) => OpenFileBottomSheet(
          openFilePickerWritable: () => _openLocalFile(context),
        ),
      );
      return;
    }
    await _openLocalFile(context);
  }

  Future<void> _openLocalFile(BuildContext context) async {
    if (KeyNestPlatform.isWeb) {
      const typeGroup = XTypeGroup(
        label: 'KeePass Databases (*.kdbx)',
        extensions: ['kdbx'],
      );
      final file = await openFile(acceptedTypeGroups: [typeGroup]);
      if (file != null) {
        final bytes = await file.readAsBytes();
        final dbName = path.basenameWithoutExtension(file.name);
        final source = FileSourceWeb(
          databaseName: dbName.isNotEmpty ? dbName : 'vault',
          uuid: AppDataBloc.createUuid(),
          initialCachedContent: FileContent(bytes),
        );
        await source.contentWrite(bytes, metadata: <String, dynamic>{});
        if (!context.mounted) {
          return;
        }
        await Navigator.of(context).push(
          CredentialsScreen.route(source),
        );
      }
      return;
    }

    if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
      await _openIosAndAndroidLocalFilePicker();
    } else {
      final file = await openFile(
        acceptedTypeGroups: const [
          XTypeGroup(
            label: 'KeePass Databases (*.kdbx)',
            extensions: ['kdbx'],
          ),
        ],
      );
      if (file != null) {
        String? macOsBookmark;
        if (KeyNestPlatform.isMacOS) {
          macOsBookmark = await SecureBookmarks().bookmark(io.File(file.path));
        }
        if (!context.mounted) {
          return;
        }
        await Navigator.of(context).push(
          CredentialsScreen.route(
            FileSourceLocal(
              FileSourceLocal.localFile(file.path),
              uuid: AppDataBloc.createUuid(),
              macOsSecureBookmark: macOsBookmark,
              filePickerIdentifier: null,
            ),
          ),
        );
      }
    }
  }

  static bool isValidKdbxHeader(Uint8List bytes) =>
      SelectFileScreen.isValidKdbxHeader(bytes);

  Future<void> _openIosAndAndroidLocalFilePicker() async {
    try {
      await FilePickerWritable().openFile((fileInfo, file) async {
        final bytes = await file.readAsBytes();
        if (bytes.isEmpty) {
          if (!mounted) {
            return;
          }
          await DialogUtils.showSimpleAlertDialog(
            context,
            'Empty File',
            'The selected file "${fileInfo.fileName ?? 'database'}" is empty (0 bytes). Please select a valid KeePass (.kdbx) file.',
            routeAppend: 'emptyFile',
          );
          return;
        }
        if (bytes.length >= 13 &&
            String.fromCharCodes(bytes.sublist(0, 13)) == '<placeholder>') {
          if (!mounted) {
            return;
          }
          await DialogUtils.showSimpleAlertDialog(
            context,
            'Incomplete / Corrupted File',
            'The selected file "${fileInfo.fileName ?? 'database'}" contains placeholder data from an incomplete file creation or save. Please select a valid .kdbx file or create a new database.',
            routeAppend: 'placeholderFile',
          );
          return;
        }
        if (!isValidKdbxHeader(bytes)) {
          if (!mounted) {
            return;
          }
          await DialogUtils.showSimpleAlertDialog(
            context,
            'Invalid KeePass File',
            'The file "${fileInfo.fileName ?? 'database'}" does not have a valid KeePass header structure. Please verify this is a genuine .kdbx database file.',
            routeAppend: 'invalidKdbx',
          );
          return;
        }
        if (!mounted) {
          return;
        }
        await Navigator.of(context).push(
          CredentialsScreen.route(
            FileSourceLocal(
              FileSourceLocal.localFile(file.path),
              uuid: AppDataBloc.createUuid(),
              filePickerIdentifier: fileInfo.toJsonString(),
              initialCachedContent: FileContent(bytes),
            ),
          ),
        );
      });
    } catch (e, stackTrace) {
      _logger.warning(
        'Error while opening file with file picker',
        e,
        stackTrace,
      );
      if (!mounted) {
        return;
      }
      await DialogUtils.showSimpleAlertDialog(
        context,
        'Error Opening File',
        'Could not access the selected file: $e',
        routeAppend: 'pickerError',
      );
    }
  }

  void _loadAndGoToCredentials(FileSource source) {
    final loc = AppLocalizations.of(context);
    asyncRunTask((progress) {
      return source
          .content()
          .last
          .then((value) {
            return Navigator.of(context).push(CredentialsScreen.route(source));
          })
          .catchError((Object error, StackTrace stackTrace) {
            _logger.fine('Error while trying to load file source $source');
            DialogUtils.showErrorDialog(
              context,
              loc.errorLoadFileFromSourceTitle,
              loc.errorLoadFileFromSourceBody(source, error),
            );
            return Future<dynamic>.error(error, stackTrace);
          });
    }, label: loc.loadingFile);
    setState(() {});
  }
}

class OpenFileBottomSheet extends StatelessWidget {
  const OpenFileBottomSheet({
    super.key,
    required this.openFilePickerWritable,
  });

  final Future<void> Function() openFilePickerWritable;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        16,
        24,
        16,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      child: KeyNestFieldGroup(
        margin: EdgeInsets.zero,
        children: [
          KeyNestSettingsTile(
            icon: KeyNestSymbols.storage,
            title: loc.filePicker,
            subtitle: loc.filePickerSubtitle,
            onTap: () async {
              Navigator.of(context).pop();
              await openFilePickerWritable();
            },
          ),
          KeyNestSettingsTile(
            icon: ImageIcon(
              const AssetImage('assets/images/logo_mark.png'),
              size: 22,
              color: KeyNestHue.indigo.content(
                Theme.of(context).brightness == Brightness.dark,
              ),
            ),
            title: loc.internalFile,
            subtitle: loc.internalFileSubtitle,
            onTap: () async {
              final navigator = Navigator.of(context);
              final parentContext = navigator.context;
              navigator.pop();
              final rootDirectory = await PathUtils().getAppDocDirectory(
                ensureCreated: true,
              );
              if (!parentContext.mounted) {
                return;
              }
              _logger.fine('Opening picker for $rootDirectory');
              final filePath = await FilesystemPicker.open(
                context: parentContext,
                rootDirectory: rootDirectory,
                fsType: FilesystemType.file,
                allowedExtensions: [AppConstants.kdbxExtension],
                fileTileSelectMode: FileTileSelectMode.wholeTile,
              );
              if (filePath == null || !parentContext.mounted) {
                _logger.fine('User canceled FilesystemPicker.');
                return;
              }
              await navigator.push(
                CredentialsScreen.route(
                  FileSourceLocal(
                    FileSourceLocal.localFile(filePath),
                    uuid: AppDataBloc.createUuid(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class OpenedFileTile extends StatelessWidget {
  const OpenedFileTile({
    super.key,
    required this.openedFile,
    this.onPressed,
    this.onLongPressed,
    required this.color,
  });

  final FileSource openedFile;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPressed;
  final Color? color;

  String get _displayPath {
    try {
      return openedFile.displayPath;
    } catch (e) {
      return CharConstants.empty;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onPressed,
      onLongPress: onLongPressed,
      onSecondaryTap: onLongPressed,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        child: Row(
          children: <Widget>[
            KeyNestCompactIconTile(
              child: openedFile.displayIcon.iconData.widget(
                size: 18,
                color: color ?? KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    openedFile.displayName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 1),
                  Text(
                    _displayPath,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
            KeyNestRowAction(
              icon: KeyNestSymbols.moreVert,
              tooltip: 'Vault options',
              onPressed: onLongPressed,
            ),
          ],
        ),
      ),
    );
  }
}

class SelectUrlDialog extends StatefulWidget {
  @override
  _SelectUrlDialogState createState() => _SelectUrlDialogState();
}

class _SelectUrlDialogState extends State<SelectUrlDialog> {
  final _formKey = GlobalKey<FormState>();
  Uri? _enteredUrl;

  String? Function(String? urlString) _parseUrl(AppLocalizations loc) {
    return (urlString) {
      final trimmed = urlString?.trim() ?? '';
      if (trimmed.isEmpty) {
        return loc.loadFromUrlErrorEnterFullUrl;
      }
      try {
        final uri = Uri.parse(trimmed);
        if (!uri.scheme.startsWith(nonNls('http')) || uri.host.isEmpty) {
          // NON-NLS
          _logger.fine(
            'User entered url with invalid schema ${FormatUtils.anonymizeUrl(trimmed)}',
          );
          return loc.loadFromUrlErrorEnterFullUrl;
        }
        _enteredUrl = uri;
        return null;
      } on FormatException catch (e) {
        _logger.fine(
          'User entered invalid url ${FormatUtils.anonymizeUrl(trimmed)}',
          e,
        );
        return loc.loadFromUrlErrorInvalidUrl;
      }
    };
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final matLoc = MaterialLocalizations.of(context);
    return AlertDialog(
      title: Text(loc.loadFromUrl),
      content: Form(
        key: _formKey,
        child: TextFormField(
          validator: _parseUrl(loc),
          onSaved: _parseUrl(loc),
          decoration: InputDecoration(
            prefixIcon: const Icon(KeyNestSymbols.cloudDownload, size: 20),
            labelText: loc.loadFromUrlEnterUrl,
            hintText: nonNls('https://'),
          ),
          keyboardType: TextInputType.url,
          autofocus: true,
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(loc.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              Navigator.of(
                context,
              ).pop(FileSourceUrl(_enteredUrl, uuid: AppDataBloc.createUuid()));
            }
          },
          child: Text(matLoc.okButtonLabel),
        ),
      ],
    );
  }
}

class CredentialsScreen extends StatefulWidget {
  const CredentialsScreen({super.key, required this.kdbxFilePath});

  static Route<void> route(FileSource kdbxFilePath) => MaterialPageRoute<void>(
    settings: const RouteSettings(name: '/credentials'),
    builder: (context) => CredentialsScreen(
      kdbxFilePath: kdbxFilePath,
    ),
  );

  final FileSource kdbxFilePath;

  @override
  _CredentialsScreenState createState() => _CredentialsScreenState();
}

abstract class KeyFile {
  Future<Uint8List> readAsBytes();

  String? get displayName;

  String? get formatName;
}

class KeyFileFile implements KeyFile {
  KeyFileFile(this.file, {this.cachedBytes, this.formatName});

  final XFile file;
  final Uint8List? cachedBytes;
  @override
  final String? formatName;

  @override
  Future<Uint8List> readAsBytes() async {
    if (cachedBytes != null) {
      return cachedBytes!;
    }
    return await file.readAsBytes();
  }

  @override
  String get displayName =>
      path.basename(file.name.isNotEmpty ? file.name : file.path);
}

class KeyFileInfo implements KeyFile {
  KeyFileInfo({required this.fileInfo, required this.bytes, this.formatName});

  final FileInfo fileInfo;
  final Uint8List bytes;
  @override
  final String? formatName;

  @override
  Future<Uint8List> readAsBytes() async => bytes;

  @override
  String? get displayName => fileInfo.fileName;
}

class KeyFileResolved implements KeyFile {
  KeyFileResolved({
    required this.displayName,
    required this.bytes,
    this.reference,
    this.formatName,
  });

  @override
  final String displayName;
  final Uint8List bytes;
  final KeyFileReference? reference;
  @override
  final String? formatName;

  @override
  Future<Uint8List> readAsBytes() async => bytes;
}

class _CredentialsScreenState extends State<CredentialsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordFocus = FocusNode();
  String? _invalidPassword;
  String? _credentialErrorMessage;
  String? _keyFileMissingNotice;

  final _controller = TextEditingController();
  Future<bool>? _loadingFile;

  late KdbxBloc _kdbxBloc;
  bool _biometricQuickUnlockSupported = false;
  bool? _biometricQuickUnlockActivated;

  KeyFile? _keyFile;

  @override
  void initState() {
    super.initState();
    unawaited(
      (() async {
        _logger.finest('Precaching...');
        try {
          await widget.kdbxFilePath.contentPreCache();
        } catch (e, stackTrace) {
          // Unlocking reads the file again and reports what is wrong.
          _logger.fine('Precaching failed', e, stackTrace);
        }
        await _loadSavedKeyFileReference();
      })(),
    );
  }

  @override
  void dispose() {
    _controller.clear();
    _passwordFocus.dispose();
    _controller.dispose();
    final kf = _keyFile;
    if (kf is KeyFileResolved) {
      kf.bytes.fillRange(0, kf.bytes.length, 0);
    }
    super.dispose();
  }

  Future<void> _loadSavedKeyFileReference() async {
    try {
      final ref = await KeyNestKeyFileStore.instance.getReference(
        widget.kdbxFilePath.uuid,
      );
      if (ref != null && mounted) {
        final bytes = await KeyNestKeyFileStore.instance.resolveKeyFileBytes(
          widget.kdbxFilePath.uuid,
        );
        if (bytes != null && mounted) {
          try {
            final parsed = KeyNestKeyFile.parse(
              bytes,
              fileName: ref.displayName,
            );
            setState(() {
              _keyFile = KeyFileResolved(
                displayName: ref.displayName,
                bytes: bytes,
                reference: ref,
                formatName: parsed.displayName,
              );
            });
          } catch (e) {
            if (mounted) {
              setState(() {
                _keyFileMissingNotice =
                    'Key file "${ref.displayName}" is damaged or invalid. Please locate and select the correct file.';
              });
            }
          }
        } else if (mounted) {
          setState(() {
            _keyFileMissingNotice =
                'Vault is configured with key file "${ref.displayName}". Please locate and select it.';
          });
        }
      }
    } catch (e) {
      _logger.fine('Failed to load saved key file reference: $e');
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _kdbxBloc = Provider.of<KdbxBloc>(context);
    _kdbxBloc.quickUnlockStorage.supportsBiometricKeyStore().then(
      (biometricQuickUnlock) => setState(() {
        _biometricQuickUnlockSupported = biometricQuickUnlock;
        _biometricQuickUnlockActivated ??= true;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: isDark
          ? KeyNestTokens.darkBackground
          : KeyNestTokens.lightBackground,
      appBar: AppBar(
        title: Text(loc.credentialsAppBarTitle),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Center(
                    child: KeyNestEntrance(
                      child: Image.asset(
                        'assets/images/logo_icon.png',
                        width: 72,
                        height: 72,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    widget.kdbxFilePath.displayName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.kdbxFilePath.displayPath,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 32),
                  PasswordInputField(
                    controller: _controller,
                    focusNode: _passwordFocus,
                    labelText: loc.masterPasswordInputLabel,
                    autovalidateMode: _invalidPassword != null
                        ? AutovalidateMode.always
                        : AutovalidateMode.onUserInteraction,
                    validator: (val) {
                      if (_invalidPassword != null && _invalidPassword == val) {
                        return _credentialErrorMessage ??
                            loc.masterPasswordIncorrectValidator;
                      }
                      return null;
                    },
                    onEditingComplete: () async {
                      FocusScope.of(context).unfocus();
                      await _tryUnlock();
                    },
                  ),
                  const SizedBox(height: 12),
                  if (_keyFileMissingNotice != null) ...[
                    KeyNestNotice(
                      message: _keyFileMissingNotice!,
                      tone: KeyNestSemanticTone.warning,
                      icon: KeyNestSymbols.key,
                      isOnPane: true,
                    ),
                    const SizedBox(height: 12),
                  ],
                  KeyNestFieldGroup(
                    margin: EdgeInsets.zero,
                    children: [
                      Builder(
                        builder: (tileCtx) => InkWell(
                          onTap: () async {
                            _invalidPassword = null;
                            _credentialErrorMessage = null;
                            if (KeyNestPlatform.isDesktopOrWeb) {
                              final result =
                                  await showDesktopKeyFileSelectionPopover(
                                    anchorContext: tileCtx,
                                    currentFileName: _keyFile?.displayName,
                                    currentFormatName: _keyFile?.formatName,
                                  );
                              if (result != null && mounted) {
                                setState(() {
                                  if (result.cleared) {
                                    _keyFile = null;
                                  } else if (result.bytes != null &&
                                      result.name != null) {
                                    _keyFile = KeyFileFile(
                                      XFile(
                                        result.path ?? '',
                                        name: result.name,
                                        bytes: result.bytes,
                                      ),
                                      cachedBytes: result.bytes,
                                      formatName: result.parsed?.displayName,
                                    );
                                    _keyFileMissingNotice = null;
                                  }
                                });
                              }
                              return;
                            }

                            if (KeyNestPlatform.isIOS ||
                                KeyNestPlatform.isAndroid) {
                              final fileInfo = await FilePickerWritable()
                                  .openFile((
                                    fileInfo,
                                    file,
                                  ) async {
                                    final bytes = await file.readAsBytes();
                                    if (!mounted) {
                                      return null;
                                    }
                                    try {
                                      final parsed = KeyNestKeyFile.parse(
                                        bytes,
                                        fileName: fileInfo.fileName,
                                      );
                                      final keyFile = KeyFileInfo(
                                        fileInfo: fileInfo,
                                        bytes: bytes,
                                        formatName: parsed.displayName,
                                      );
                                      setState(() {
                                        _keyFile = keyFile;
                                        _keyFileMissingNotice = null;
                                      });
                                    } on KeyFileValidationException catch (e) {
                                      if (mounted) {
                                        await DialogUtils.showSimpleAlertDialog(
                                          context,
                                          'Invalid Key File',
                                          e.message,
                                          routeAppend: 'invalidKeyFile',
                                        );
                                      }
                                      return null;
                                    }
                                    return fileInfo;
                                  });
                              if (mounted &&
                                  fileInfo == null &&
                                  _keyFile == null) {
                                setState(() => _keyFile = null);
                              }
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 6, 8, 6),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                minHeight: KeyNestTokens.minTouchTarget,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    KeyNestSymbols.key,
                                    size: 20,
                                    color: _keyFile == null
                                        ? KeyNestTokens.textSecondaryFor(isDark)
                                        : theme.colorScheme.primary,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          _keyFile == null
                                              ? loc.useKeyFile
                                              : path.basename(
                                                  _keyFile!.displayName!,
                                                ),
                                          style: theme.textTheme.titleSmall,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        if (_keyFile != null &&
                                            _keyFile!.formatName != null) ...[
                                          Text(
                                            _keyFile!.formatName!,
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                                  color:
                                                      KeyNestTokens.textSecondaryFor(
                                                        isDark,
                                                      ),
                                                ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  if (_keyFile != null)
                                    IconButton(
                                      icon: const Icon(
                                        KeyNestSymbols.close,
                                        size: 18,
                                      ),
                                      onPressed: () async {
                                        final ref = await KeyNestKeyFileStore
                                            .instance
                                            .getReference(
                                              widget.kdbxFilePath.uuid,
                                            );
                                        if (mounted) {
                                          setState(() {
                                            _keyFile = null;
                                            if (ref != null) {
                                              _keyFileMissingNotice =
                                                  'Vault is configured with key file "${ref.displayName}". Please locate and select it.';
                                            } else {
                                              _keyFileMissingNotice = null;
                                            }
                                          });
                                        }
                                      },
                                      tooltip: 'Deselect key file',
                                    )
                                  else
                                    Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: Icon(
                                        KeyNestSymbols.chevronRight,
                                        size: 18,
                                        color: KeyNestTokens.textTertiaryFor(
                                          isDark,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (_biometricQuickUnlockSupported)
                        KeyNestSwitchRow(
                          icon: KeyNestSymbols.fingerprint,
                          title: loc.saveMasterPasswordBiometric,
                          value: _biometricQuickUnlockActivated ?? false,
                          onChanged: (value) => setState(() {
                            _biometricQuickUnlockActivated = value;
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  if (_loadingFile != null)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: KeyNestProgressIndicator(),
                      ),
                    )
                  else
                    PrimaryButton(
                      key: const ValueKey('continue'),
                      onPressed: () async {
                        await _tryUnlock();
                      },
                      icon: const Icon(KeyNestSymbols.lockOpen, size: 20),
                      child: Text(loc.dialogContinue),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _fileExtension() {
    final filePath = widget.kdbxFilePath.displayPath;
    return path.extension(filePath);
  }

  Future<void> _tryUnlock() async {
    if (_formKey.currentState!.validate()) {
      final deps = Provider.of<Deps>(context, listen: false);
      final loc = AppLocalizations.of(context);
      final analytics = deps.analytics;
      final kdbxBloc = deps.kdbxBloc;
      final pw = _controller.text;

      // Enforce persistent vault-specific key file requirement:
      // If this vault has a configured key file reference, a key file must be provided.
      // Do not silently ignore, bypass, or attempt password-only decryption.
      final savedRef = await KeyNestKeyFileStore.instance.getReference(
        widget.kdbxFilePath.uuid,
      );
      if (savedRef != null && _keyFile == null) {
        if (!mounted) {
          return;
        }
        setState(() {
          _credentialErrorMessage =
              'This vault is protected with key file "${savedRef.displayName}". Please locate and select the key file to unlock.';
          _keyFileMissingNotice =
              'Vault is configured with key file "${savedRef.displayName}". Please locate and select it.';
          _invalidPassword = pw;
          _formKey.currentState!.validate();
        });
        return;
      }

      final stopWatch = Stopwatch();
      BiometricLifecycleTracker.instance.start('open_existing_vault');
      BiometricLifecycleTracker.instance.mark(
        'open_existing_vault',
        'credential_prep',
      );
      try {
        stopWatch.start();
        final Credentials credentials;
        if (_keyFile != null) {
          final keyFileContents = await _keyFile!.readAsBytes();
          credentials = KeyNestKeyFile.createCompositeCredentials(
            password: pw.isNotEmpty ? pw : null,
            keyFileBytes: keyFileContents,
          );
        } else {
          credentials = Credentials.composite(
            pw == CharConstants.empty ? null : ProtectedValue.fromString(pw),
            null,
          );
        }
        final openFileStream = kdbxBloc.openFile(
          widget.kdbxFilePath,
          credentials,
          addToQuickUnlock: _biometricQuickUnlockActivated ?? false,
        );
        // TODO handle subsequent errors.
        final openIt = StreamIterator(openFileStream);
        _loadingFile = openIt.moveNext();
        setState(() {});
        final result = await _loadingFile;
        BiometricLifecycleTracker.instance.mark(
          'open_existing_vault',
          'kdbx_loading_init',
        );
        _logger.info('waited for file $result');
        await KeyNestPreferencesService.setCompletedOnboarding(true);
        final fileResult = openIt.current;
        analytics.trackTiming(
          'tryUnlockFile',
          fileResult.unlockStopwatch!.elapsedMilliseconds,
          category: 'unlock',
          label: 'successfully unlocked (${fileResult.fileContent!.source})',
        );
        analytics.events.trackTryUnlock(
          action: TryUnlockResult.success,
          ext: _fileExtension(),
          source: widget.kdbxFilePath.typeDebug,
        );
        final fileSource = fileResult.kdbxOpenedFile!.fileSource;
        if (_keyFile != null) {
          String? macOsBookmark;
          String? filePath;
          String? filePickerIdentifier;
          if (_keyFile is KeyFileFile) {
            filePath = (_keyFile as KeyFileFile).file.path;
            if (KeyNestPlatform.isMacOS) {
              try {
                macOsBookmark = await SecureBookmarks().bookmark(
                  io.File(filePath),
                );
              } catch (_) {}
            }
          } else if (_keyFile is KeyFileInfo) {
            filePickerIdentifier = (_keyFile as KeyFileInfo).fileInfo
                .toJsonString();
          } else if (_keyFile is KeyFileResolved) {
            final ref = (_keyFile as KeyFileResolved).reference;
            filePath = ref?.filePath;
            filePickerIdentifier = ref?.filePickerIdentifier;
            macOsBookmark = ref?.macOsBookmark;
          }

          await KeyNestKeyFileStore.instance.saveReference(
            vaultUuid: fileSource.uuid,
            displayName: _keyFile!.displayName ?? 'keyfile',
            filePath: filePath,
            filePickerIdentifier: filePickerIdentifier,
            macOsBookmark: macOsBookmark,
            formatName: _keyFile!.formatName,
          );
        }
        KeyNestVaultScope.instance.setSelectedVault(
          kdbxBloc,
          fileResult.kdbxOpenedFile!.kdbxFile,
        );
        KeyNestVaultScope.instance.notifyScopeChanged();
        unawaited(
          kdbxBloc.continueLoadInBackground(
            openIt,
            debugName: fileSource.displayName,
            fileSource: fileSource,
          ),
        );
        if (KeyNestPlatform.isAndroid &&
            await AutofillService().hasPendingAutofillRequest() &&
            mounted) {
          await AutofillResumeHelper.resumeAutofill(context, kdbxBloc);
          return;
        }
        if (mounted) {
          unawaited(
            Navigator.of(
              context,
            ).pushAndRemoveUntil(MainAppScaffold.route(), (route) => false),
          );
        }
      } on KdbxInvalidKeyException catch (e, stackTrace) {
        _logger.fine('Invalid credentials.', e, stackTrace);
        analytics.trackTiming(
          'tryUnlockFile',
          stopWatch.elapsedMilliseconds,
          category: 'unlock',
          label: 'invalid credentials',
        );
        analytics.events.trackTryUnlock(
          action: TryUnlockResult.invalidCredential,
          ext: _fileExtension(),
          source: widget.kdbxFilePath.typeDebug,
        );
        if (!mounted) {
          _logger.warning(
            'Credential screen no longer mounted when handling error.',
          );
          return;
        }
        setState(() {
          _invalidPassword = pw;
          if (_keyFile == null) {
            _credentialErrorMessage =
                'Invalid master password or missing key file. If this vault requires a key file, please select it below.';
          } else {
            _credentialErrorMessage =
                'Decryption failed. The master password or key file is incorrect.';
          }
          _formKey.currentState!.validate();
        });
        // Ready to type over the wrong password.
        _controller.selection = TextSelection(
          baseOffset: 0,
          extentOffset: _controller.text.length,
        );
        _passwordFocus.requestFocus();
      } on FileAlreadyOpenException catch (e, stackTrace) {
        _logger.fine('File already open.', e, stackTrace);
        final dbName = widget.kdbxFilePath.displayName;
        if (mounted) {
          await DialogUtils.showSimpleAlertDialog(
            context,
            'Vault Already Open',
            'The database "$dbName" is already open in KeyNest.',
            routeAppend: 'alreadyOpen',
          );
          if (mounted) {
            Navigator.of(context).pop();
          }
        }
      } on KdbxInvalidFileStructure catch (e, stackTrace) {
        _logger.fine(
          'Invalid file structore for file ${widget.kdbxFilePath}',
          e,
          stackTrace,
        );
        await _handleOpenError(
          analytics: analytics,
          result: TryUnlockResult.invalidFileStructure,
          errorTitle: loc.errorOpenFileInvalidFileStructureTitle,
          errorBody: loc.errorOpenFileInvalidFileStructureBody(
            widget.kdbxFilePath.displayName,
          ),
          stopWatch: stopWatch,
        );
      } catch (e, stackTrace) {
        _logger.fine('Unable to open kdbx file. ', e, stackTrace);
        await _handleOpenError(
          analytics: analytics,
          result: TryUnlockResult.failure,
          errorTitle: loc.errorUnlockFileTitle,
          errorBody: loc.errorUnlockFileBody(e),
          stopWatch: stopWatch,
        );
      } finally {
        if (mounted) {
          setState(() {
            _loadingFile = null;
          });
        } else {
          _logger.warning(
            'User navigated away from $runtimeType, '
            'not updating UI.',
          );
        }
      }
    }
  }

  Future<void> _handleOpenError({
    required Analytics analytics,
    required TryUnlockResult result,
    required String errorTitle,
    required String errorBody,
    required Stopwatch stopWatch,
  }) async {
    analytics.trackTiming(
      'tryUnlockFile',
      stopWatch.elapsedMilliseconds,
      category: 'unlock',
      label: 'error: $result',
    );
    analytics.events.trackTryUnlock(
      action: TryUnlockResult.alreadyOpen,
      ext: _fileExtension(),
      source: widget.kdbxFilePath.typeDebug,
    );
    await DialogUtils.showErrorDialog(
      context,
      errorTitle,
      errorBody,
      routeAppend: 'errorOpenFile',
    );
  }
}
