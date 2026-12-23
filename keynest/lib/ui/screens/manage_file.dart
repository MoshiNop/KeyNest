import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_async_utils/flutter_async_utils.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/master_password_change.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/ui/widgets/savefile/save_file_diag_button.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/logging_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';

final _logger = Logger('manage_file');

class ManageFileScreen extends StatefulWidget {
  const ManageFileScreen({super.key, required this.fileSource});

  final FileSource fileSource;

  static Route<void> route(FileSource fileSource) => MaterialPageRoute(
    settings: const RouteSettings(name: '/manageFile'),
    builder: (context) => ManageFileScreen(
      fileSource: fileSource,
    ),
  );

  @override
  _ManageFileScreenState createState() => _ManageFileScreenState();
}

class _ManageFileScreenState extends State<ManageFileScreen>
    with StreamSubscriberMixin {
  FileSource? _currentFileSource;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_currentFileSource == null) {
      _init();
    }
  }

  void _init() {
    // when changing the database name, we have to refresh the file source.
    final kdbxBloc = Provider.of<KdbxBloc>(context);
    _currentFileSource = widget.fileSource;
    handleSubscription(
      kdbxBloc.openedFilesChanged.listen((event) {
        setState(() {
          final newFile = kdbxBloc.fileForFileSource(widget.fileSource);
          if (newFile != null) {
            _currentFileSource = newFile.fileSource;
          }
        });
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentFileSource!.displayName),
      ),
      body: ManageFile(
        fileSource: _currentFileSource!,
        onFileSourceChanged: (fileSource) => setState(() {
          _currentFileSource = fileSource;
        }),
      ),
    );
  }
}

class ManageFile extends StatefulWidget {
  const ManageFile({
    super.key,
    required this.fileSource,
    required this.onFileSourceChanged,
  });

  final FileSource fileSource;
  final void Function(FileSource newFileSource) onFileSourceChanged;

  @override
  _ManageFileState createState() => _ManageFileState();
}

class _ManageFileState extends State<ManageFile> with FutureTaskStateMixin {
  late KdbxBloc _kdbxBloc;
  KdbxOpenedFile? _file;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_file == null) {
      _init();
    }
  }

  @override
  void didUpdateWidget(ManageFile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fileSource != widget.fileSource) {
      _init();
    }
  }

  void _init() {
    _logger.fine('Updating widget. _init()');
    _kdbxBloc = Provider.of<KdbxBloc>(context);
    _file = _kdbxBloc.openedFiles[widget.fileSource];
  }

  @override
  Widget build(BuildContext context) {
    _kdbxBloc = Provider.of<KdbxBloc>(context);
    _file = _kdbxBloc.openedFiles[widget.fileSource];
    final file = _file;
    if (file == null) {
      return const SizedBox.shrink();
    }
    _logger.finest('Is rebuilding with color ${file.openedFile.color}');
    final databaseName = file.fileSource.displayName;
    final loc = AppLocalizations.of(context);
    final env = Provider.of<Env>(context);
    // kdbx3 keeps no transformed key, so the autofill mirror has nothing to
    // cache and the extension could never open the copy. See [AutofillMirror].
    final canAutofill = file.kdbxFile.header.version >= KdbxVersion.V4;
    return ProgressOverlay(
      task: task,
      child: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 8),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                KeyNestSettingsGroup(
                  children: [
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.inventory2,
                      title: databaseName,
                      trailing: const KeyNestTileChevron(
                        icon: KeyNestSymbols.edit,
                      ),
                      onTap: () async {
                        final newName = await SimplePromptDialog(
                          title: loc.databaseRenameInputLabel,
                          initialValue: databaseName,
                        ).show(context);
                        if (newName == null) {
                          _logger.fine('changing database name was canceled.');
                          return;
                        }
                        if (!mounted) {
                          return;
                        }
                        setState(() {
                          _file!.kdbxFile.body.meta.databaseName.set(newName);
                        });
                        await asyncRunTask((progress) async {
                          await Future<void>.delayed(
                            const Duration(milliseconds: 100),
                          );
                          await _kdbxBloc.saveAs(
                            _file!,
                            _file!.fileSource.copyWithDatabaseName(newName),
                          );
                        }, label: loc.saving);
                      },
                    ),
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.folderOpen,
                      title: loc.databasePath,
                      subtitle: _file!.fileSource.displayPath,
                      hasIconButtonAtEnd: true,
                      trailing: SaveFileAsDialogButton(
                        file: _file!,
                        onSave: (fileSave) {
                          asyncRunTask((progress) async {
                            final f = await fileSave;
                            widget.onFileSourceChanged(f.fileSource);
                          }, label: loc.saving);
                        },
                        includeLocal: true,
                      ),
                    ),
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.palette,
                      title: loc.databaseColor,
                      subtitle: loc.databaseColorChoose,
                      trailing: CircleColor(
                        color: _file!.openedFile.color,
                        circleSize: 22,
                      ),
                      onTap: () async {
                        final newColor = await ColorPickerDialog(
                          initialColor: _file!.openedFile.color,
                        ).show(context);
                        _logger.fine('Selected color $newColor');
                        if (newColor == null) {
                          return;
                        }
                        _file = await _kdbxBloc.updateOpenedFile(
                          _file!,
                          (b) => b.colorCode = newColor.toARGB32(),
                        );
                        if (!mounted) {
                          return;
                        }
                        setState(() {});
                      },
                    ),
                    // iOS only for now: the credential provider extension is what
                    // consumes this, and there is none on the other platforms.
                    if (KeyNestPlatform.isIOS) ...[
                      SwitchListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        secondary: const KeyNestTileIcon(
                          icon: KeyNestSymbols.password,
                        ),
                        title: Text(loc.databaseAutofill),
                        // Explicitly inform users when KDBX3 format cannot support autofill key caching.
                        subtitle: Text(
                          !canAutofill
                              ? loc.databaseAutofillNeedsKdbx4
                              : _file!.openedFile.autofillEnabledOrDefault
                              ? loc.databaseAutofillCopyWarning
                              : loc.databaseAutofillSubtitle,
                        ),
                        value:
                            canAutofill &&
                            _file!.openedFile.autofillEnabledOrDefault,
                        onChanged: !canAutofill
                            ? null
                            : (enabled) async {
                                // updateOpenedFile writes or removes the app group
                                // copy and the cached key; nothing else has to
                                // happen here.
                                _file = await _kdbxBloc.updateOpenedFile(
                                  _file!,
                                  (b) => b.autofillEnabled = enabled,
                                );
                                if (!context.mounted) {
                                  return;
                                }
                                setState(() {});
                                if (enabled) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        loc.databaseAutofillSystemHint,
                                      ),
                                    ),
                                  );
                                }
                              },
                      ),
                    ],
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.enhancedEncryption,
                      title: loc.databaseKdbxVersion,
                      subtitle:
                          _file!.kdbxFile.header.version.toString() +
                          nonNls(' (${_debugKdfType(_file!.kdbxFile)})'),
                      hasIconButtonAtEnd:
                          _file!.kdbxFile.header.version < KdbxVersion.V4,
                      trailing: _file!.kdbxFile.header.version < KdbxVersion.V4
                          ? IconButton(
                              icon: const Icon(KeyNestSymbols.upgrade),
                              tooltip: loc.databaseKdbxUpgradeVersion(
                                KdbxVersion.V4,
                              ),
                              onPressed: asyncTaskCallback((progress) async {
                                final confirmed =
                                    await DialogUtils.showConfirmDialog(
                                      context: context,
                                      params: ConfirmDialogParams(
                                        title: loc.databaseKdbxUpgradeVersion(
                                          KdbxVersion.V4,
                                        ),
                                        content:
                                            'Upgrading to KDBX 4 (Argon2) is irreversible and older KDBX 3 clients will not be able to open this database. Continue?',
                                      ),
                                    );
                                if (!confirmed || !context.mounted) {
                                  return;
                                }
                                _file!.kdbxFile.upgrade(KdbxVersion.V4.major);
                                await _kdbxBloc.saveFile(_file!.kdbxFile);
                                if (!context.mounted) {
                                  return;
                                }
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      loc.databaseKdbxUpgradeSuccessful,
                                    ),
                                  ),
                                );
                              }),
                            )
                          : null,
                    ),
                  ],
                ),
                KeyNestSettingsGroup(
                  children: <Widget>[
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.refresh,
                      title: loc.databaseReload,
                      trailing: const SizedBox.shrink(),
                      onTap: asyncTaskCallback((progress) async {
                        final appender = MemoryAppender()
                          ..attachToLogger(Logger.root);
                        var lastStatus = ReloadStatus.error;
                        try {
                          await for (final status in _kdbxBloc.reload(_file!)) {
                            lastStatus = status;
                            progress.progressLabel = loc.progressStatus(status);
                          }
                        } catch (e, stackTrace) {
                          lastStatus = ReloadStatus.error;
                          _logger.severe('Error during merge.', e, stackTrace);
                        } finally {
                          // make sure logs are processed
                          await Future<void>.delayed(
                            const Duration(milliseconds: 100),
                          );
                          await appender.dispose();
                          // ignore: use_build_context_synchronously
                          if (context.mounted) {
                            await LogViewerDialog(
                              title: loc.finishedMerge(lastStatus),
                              log: appender.log,
                            ).open(context);
                          }
                        }
                      }),
                    ),
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.key,
                      title: loc.changeMasterPasswordActionLabel,
                      onTap: () {
                        Navigator.of(context).push(
                          MasterPasswordChangeScreen.route(
                            fileSource: widget.fileSource,
                          ),
                        );
                      },
                    ),
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.lock,
                      title: loc.closeAndLockFile,
                      trailing: const SizedBox.shrink(),
                      onTap: () async {
                        final navigator = Navigator.of(context);
                        final kdbxFile = _file?.kdbxFile;
                        if (kdbxFile != null) {
                          await _kdbxBloc.close(kdbxFile);
                        }
                        if (mounted) {
                          navigator.pop();
                        }
                      },
                    ),
                    if (env.isDebug && kDebugMode) ...[
                      KeyNestSettingsTile(
                        icon: KeyNestSymbols.code,
                        trailing: const SizedBox.shrink(),
                        onTap: () async {
                          await Clipboard.setData(
                            ClipboardData(
                              text: _file!.kdbxFile.body.toXml().toXmlString(
                                pretty: true,
                              ),
                            ),
                          );
                        },
                        title: nonNls(
                          'DEBUG: Copy XML (${_file!.kdbxFile.dirtyObjects.length} dirty)',
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @NonNls
  String _debugKdfType(KdbxFile file) {
    final cipher = file.header.cipher;
    final cipherName = cipher.toString().split('.').last;
    final innerEncryption = file.header.innerRandomStreamEncryption
        .toString()
        .split('.')
        .last;
    var ret = 'Cipher: $cipherName, Inner: $innerEncryption';
    if (file.header.version < KdbxVersion.V4) {
      return '$ret, Kdf: AES, rounds: ${file.header.v3KdfTransformRounds}';
    } else {
      // kdbx 4
      final kdf = file.header.readKdfParameters;
      final kdfType = KeyEncrypterKdf.kdfTypeFor(kdf);
      switch (kdfType) {
        case KdfType.Aes:
          ret += ', Kdf: AES, rounds: ${KdfField.rounds.read(kdf)}';
          break;
        case KdfType.Argon2:
          final p = KdfField.parallelism.read(kdf);
          final m = KdfField.memory.read(kdf);
          final i = KdfField.iterations.read(kdf);
          ret += ', Kdf: Argon2, parallelism: $p, memory: $m, iterations: $i';
          break;
      }
    }
    return ret;
  }
}

class CircleColor extends StatelessWidget {
  const CircleColor({
    super.key,
    this.color,
    this.elevation,
    this.circleSize,
  });

  final Color? color;
  final double? elevation;
  final double? circleSize;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: elevation ?? 0,
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: CircleAvatar(
        radius: circleSize! / 2,
        backgroundColor: color,
        child: null,
      ),
    );
  }
}

class ColorPickerDialog extends StatefulWidget {
  const ColorPickerDialog({super.key, this.initialColor});

  final Color? initialColor;

  Future<Color?> show(BuildContext context) =>
      showDialog<Color>(context: context, builder: (context) => this);

  @override
  _ColorPickerDialogState createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<ColorPickerDialog> {
  Color? _selectedColor;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void didUpdateWidget(ColorPickerDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialColor != widget.initialColor) {
      _init();
    }
  }

  void _init() {
    _selectedColor =
        KeyNestTheme.defaultFileColors.firstWhereOrNull(
          (color) => color.toARGB32() == widget.initialColor?.toARGB32(),
        ) ??
        widget.initialColor;
  }

  @override
  Widget build(BuildContext context) {
    _logger.finest('selectedColor:$_selectedColor');
    final matLoc = MaterialLocalizations.of(context);
    return AlertDialog(
      title: Text(AppLocalizations.of(context).databaseColor),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            BlockPicker(
              availableColors: KeyNestTheme.defaultFileColors,
              pickerColor: _selectedColor ?? Colors.white,
              layoutBuilder: (context, colors, child) => Wrap(
                spacing: 4,
                runSpacing: 4,
                children: [for (final color in colors) child(color)],
              ),
              itemBuilder: (color, isSelected, onSelect) => InkResponse(
                radius: 24,
                onTap: onSelect,
                child: SizedBox.square(
                  dimension: 48,
                  child: Center(
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: color,
                      child: isSelected
                          ? Icon(
                              KeyNestSymbols.check,
                              size: 20,
                              color: useWhiteForeground(color)
                                  ? Colors.white
                                  : Colors.black,
                            )
                          : null,
                    ),
                  ),
                ),
              ),
              onColorChanged: (color) {
                setState(() {
                  _selectedColor = color;
                });
              },
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(_selectedColor);
          },
          child: Text(matLoc.okButtonLabel),
        ),
      ],
    );
  }
}
