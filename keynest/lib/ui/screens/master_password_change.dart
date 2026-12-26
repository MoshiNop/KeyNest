import 'dart:io' as io;

import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/key_file_store.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/ui/widgets/password_strength_display.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/key_file_handler.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:macos_secure_bookmarks/macos_secure_bookmarks.dart';
import 'package:provider/provider.dart';
import 'package:zxcvbn/zxcvbn.dart';

final _logger = Logger('master_password_change');

typedef KeyNestChangeMasterPasswordScreen = MasterPasswordChangeScreen;

class MasterPasswordChangeScreen extends StatefulWidget {
  const MasterPasswordChangeScreen({
    super.key,
    this.fileSource,
  });

  static Route<void> route({
    FileSource? fileSource,
  }) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        builder: (context) =>
            MasterPasswordChangeScreen(fileSource: fileSource),
        settings: const RouteSettings(name: 'masterPasswordChange'),
        maxWidth: 500,
        maxHeight: 600,
      );
    }
    return MaterialPageRoute(
      builder: (context) => MasterPasswordChangeScreen(fileSource: fileSource),
      settings: const RouteSettings(name: 'masterPasswordChange'),
    );
  }

  final FileSource? fileSource;

  static Future<String?> _tryGetVaultUuid(
    KdbxBloc kdbxBloc,
    KdbxFile file,
  ) async {
    try {
      return kdbxBloc.fileForKdbxFile(file).fileSource.uuid;
    } catch (_) {
      return null;
    }
  }

  static Future<bool> validateCurrentPassword({
    required KdbxBloc kdbxBloc,
    required KdbxFile file,
    required String currentPassword,
  }) async {
    try {
      final existingCreds = file.credentials;
      KeyFileCredentials? activeKeyFile;
      if (existingCreds is KeyFileComposite && existingCreds.keyFile != null) {
        activeKeyFile = existingCreds.keyFile;
      } else {
        final vaultUuid = await _tryGetVaultUuid(kdbxBloc, file);
        if (vaultUuid != null) {
          final storedBytes = await KeyNestKeyFileStore.instance
              .resolveKeyFileBytes(vaultUuid);
          if (storedBytes != null && storedBytes.isNotEmpty) {
            final parsed = KeyNestKeyFile.parse(storedBytes);
            activeKeyFile = KeyFileCredentials.fromBytes(parsed.keyBytes);
          } else if (await KeyNestKeyFileStore.instance.hasKeyFile(vaultUuid)) {
            // Vault has a configured key file that could not be resolved.
            return false;
          }
        }
      }

      final passwordCreds = currentPassword.isNotEmpty
          ? PasswordCredentials(ProtectedValue.fromString(currentPassword))
          : null;
      final Credentials candidate = activeKeyFile != null
          ? KeyFileComposite(
              password: passwordCreds,
              keyFile: activeKeyFile,
            )
          : Credentials(ProtectedValue.fromString(currentPassword));

      if (existingCreds is KeyFileComposite) {
        return listEquals(candidate.getHash(), existingCreds.getHash());
      }

      try {
        final existingHash = existingCreds.getHash();
        if (listEquals(candidate.getHash(), existingHash)) {
          return true;
        }
        return false;
      } on UnsupportedError {
        // getHash() not supported for post-KDF TransformedKeyCredentials
      }

      // Fallback: test read against cached bytes
      final openedFile = kdbxBloc.fileForKdbxFile(file);
      final cachedBytes = openedFile.kdbxFileContent.content;
      await kdbxBloc.kdbxFormat.read(cachedBytes, candidate);
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<void> updateMasterPassword({
    required KdbxBloc kdbxBloc,
    required KdbxFile file,
    required String newPassword,
    Uint8List? newKeyFileBytes,
    bool removeKeyFile = false,
  }) async {
    final Credentials newCredentials;
    if (removeKeyFile) {
      newCredentials = Credentials(ProtectedValue.fromString(newPassword));
    } else if (newKeyFileBytes != null && newKeyFileBytes.isNotEmpty) {
      final keyResult = KeyNestKeyFile.parse(newKeyFileBytes);
      newCredentials = KeyFileComposite(
        password: PasswordCredentials(ProtectedValue.fromString(newPassword)),
        keyFile: KeyFileCredentials.fromBytes(keyResult.keyBytes),
      );
    } else if (file.credentials is KeyFileComposite &&
        (file.credentials as KeyFileComposite).keyFile != null) {
      final existingComposite = file.credentials as KeyFileComposite;
      newCredentials = KeyFileComposite(
        password: PasswordCredentials(ProtectedValue.fromString(newPassword)),
        keyFile: existingComposite.keyFile,
      );
    } else {
      KeyFileCredentials? storedKeyFile;
      final vaultUuid = await _tryGetVaultUuid(kdbxBloc, file);
      if (vaultUuid != null &&
          await KeyNestKeyFileStore.instance.hasKeyFile(vaultUuid)) {
        final storedBytes = await KeyNestKeyFileStore.instance
            .resolveKeyFileBytes(vaultUuid);
        if (storedBytes == null || storedBytes.isEmpty) {
          throw StateError(
            'Vault is protected with a key file that could not be read. Please re-select the key file before updating the master password.',
          );
        }
        final parsed = KeyNestKeyFile.parse(storedBytes);
        storedKeyFile = KeyFileCredentials.fromBytes(parsed.keyBytes);
      }
      if (storedKeyFile != null) {
        newCredentials = KeyFileComposite(
          password: PasswordCredentials(ProtectedValue.fromString(newPassword)),
          keyFile: storedKeyFile,
        );
      } else {
        newCredentials = Credentials(ProtectedValue.fromString(newPassword));
      }
    }
    final savedContent = await kdbxBloc.saveFile(
      file,
      updateCredentials: newCredentials,
    );

    // Cryptographically verify that the re-encrypted vault can be successfully decrypted with newCredentials
    if (savedContent.content.isNotEmpty) {
      final verifiedFile = await kdbxBloc.kdbxFormat.read(
        savedContent.content,
        newCredentials,
      );
      if (verifiedFile.body.rootGroup.uuid != file.body.rootGroup.uuid) {
        throw StateError(
          'Re-encryption verification failed: root UUID mismatch',
        );
      }
    }
  }

  @override
  State<MasterPasswordChangeScreen> createState() =>
      _MasterPasswordChangeScreenState();
}

class _MasterPasswordChangeScreenState
    extends State<MasterPasswordChangeScreen> {
  static final _zxcvbn = Zxcvbn();

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _currentFocusNode = FocusNode();
  final _newFocusNode = FocusNode();
  final _confirmFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();

  FileSource? _selectedFileSource;
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSaving = false;

  bool _removeKeyFile = false;
  bool _hasStoredKeyFile = false;
  Uint8List? _newKeyFileBytes;
  String? _newKeyFileName;
  String? _newKeyFilePath;
  String? _newKeyFilePickerIdentifier;
  String? _newKeyFileMacOsBookmark;
  KeyNestKeyFileResult? _newKeyFileResult;

  Result? _newPasswordStrength;
  String? _currentPasswordError;
  String? _newPasswordError;
  String? _confirmPasswordError;

  @override
  void initState() {
    super.initState();
    _selectedFileSource = widget.fileSource;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _refreshStoredKeyFileState();
      }
    });
  }

  Future<void> _refreshStoredKeyFileState([FileSource? sourceOverride]) async {
    try {
      final kdbxBloc = context.read<KdbxBloc>();
      final openedFilesList = kdbxBloc.openedFilesWithSources.toList();
      final source =
          sourceOverride ??
          _selectedFileSource ??
          openedFilesList.firstOrNull?.key;
      if (source == null) {
        return;
      }
      final hasRef = await KeyNestKeyFileStore.instance.hasKeyFile(source.uuid);
      if (mounted && _hasStoredKeyFile != hasRef) {
        setState(() {
          _hasStoredKeyFile = hasRef;
        });
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _currentPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _currentFocusNode.dispose();
    _newFocusNode.dispose();
    _confirmFocusNode.dispose();
    super.dispose();
  }

  void _onVaultChanged(FileSource? newSource) {
    if (newSource == null || newSource == _selectedFileSource) {
      return;
    }
    setState(() {
      _selectedFileSource = newSource;
      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();
      _currentPasswordError = null;
      _newPasswordError = null;
      _confirmPasswordError = null;
      _newPasswordStrength = null;
      _removeKeyFile = false;
      _hasStoredKeyFile = false;
      _newKeyFileBytes = null;
      _newKeyFileName = null;
      _newKeyFilePath = null;
      _newKeyFileResult = null;
    });
    _refreshStoredKeyFileState(newSource);
  }

  Future<void> _pickNewKeyFile() async {
    final loc = context.loc;
    try {
      if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
        await FilePickerWritable().openFile((fileInfo, file) async {
          final bytes = await file.readAsBytes();
          if (!mounted) {
            return fileInfo;
          }
          try {
            final parsed = KeyNestKeyFile.parse(
              bytes,
              fileName: fileInfo.fileName,
            );
            setState(() {
              _newKeyFileResult = parsed;
              _newKeyFileName = fileInfo.fileName;
              _newKeyFileBytes = bytes;
              _newKeyFilePickerIdentifier = fileInfo.toJsonString();
              _newKeyFilePath = null;
              _newKeyFileMacOsBookmark = null;
              _removeKeyFile = false;
            });
          } on KeyFileValidationException catch (e) {
            if (mounted) {
              await DialogUtils.showSimpleAlertDialog(
                context,
                loc.keyFileInvalidTitle,
                e.message,
                routeAppend: 'invalidKeyFile',
              );
            }
          }
          return fileInfo;
        });
      } else {
        final typeGroup = XTypeGroup(
          label: loc.keyFileTypeGroup,
          extensions: const ['key', 'keyx', 'xml', 'bin', 'txt'],
        );
        final file = await openFile(acceptedTypeGroups: [typeGroup]);
        if (file != null) {
          final bytes = await file.readAsBytes();
          try {
            final parsed = KeyNestKeyFile.parse(bytes, fileName: file.name);
            String? macOsBookmark;
            if (KeyNestPlatform.isMacOS) {
              macOsBookmark = await SecureBookmarks().bookmark(
                io.File(file.path),
              );
            }
            if (!mounted) {
              return;
            }
            setState(() {
              _newKeyFileResult = parsed;
              _newKeyFileName = file.name;
              _newKeyFileBytes = bytes;
              _newKeyFilePath = file.path;
              _newKeyFilePickerIdentifier = null;
              _newKeyFileMacOsBookmark = macOsBookmark;
              _removeKeyFile = false;
            });
          } on KeyFileValidationException catch (e) {
            if (mounted) {
              await DialogUtils.showSimpleAlertDialog(
                context,
                loc.keyFileInvalidTitle,
                e.message,
                routeAppend: 'invalidKeyFile',
              );
            }
          }
        }
      }
    } catch (e) {
      _logger.warning('Failed to pick key file: $e');
    }
  }

  Future<void> _handleSubmit({
    required KdbxBloc kdbxBloc,
    required KdbxFile selectedFile,
  }) async {
    final loc = context.loc;
    FocusScope.of(context).unfocus();

    setState(() {
      _currentPasswordError = null;
      _newPasswordError = null;
      _confirmPasswordError = null;
    });

    final currentPassword = _currentPasswordController.text;
    final newPassword = _newPasswordController.text;
    final confirmPassword = _confirmPasswordController.text;

    var hasValidationErrors = false;

    final credentials = selectedFile.credentials;
    final hasKeyFileOnly =
        credentials is KeyFileComposite &&
        credentials.keyFile != null &&
        credentials.password == null;
    final changesKeyFile = _removeKeyFile || _newKeyFileBytes != null;

    if (currentPassword.isEmpty && !hasKeyFileOnly) {
      _currentPasswordError = loc.masterPasswordChangeCurrentMissing;
      hasValidationErrors = true;
    }

    if (newPassword.isEmpty) {
      _newPasswordError = loc.masterPasswordChangeNewMissing;
      hasValidationErrors = true;
    } else if (newPassword.length < AppConstants.minMasterPasswordLength) {
      _newPasswordError = loc.masterPasswordTooShort;
      hasValidationErrors = true;
    }

    if (confirmPassword.isEmpty) {
      _confirmPasswordError = loc.masterPasswordChangeConfirmMissing;
      hasValidationErrors = true;
    } else if (newPassword != confirmPassword) {
      _confirmPasswordError = loc.masterPasswordChangeMismatch;
      hasValidationErrors = true;
    }

    if (!hasValidationErrors &&
        !changesKeyFile &&
        currentPassword == newPassword) {
      _newPasswordError = loc.masterPasswordChangeUnchanged;
      hasValidationErrors = true;
    }

    if (hasValidationErrors) {
      setState(() {});
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // 1. Validate current password
      final isCurrentValid =
          await MasterPasswordChangeScreen.validateCurrentPassword(
            kdbxBloc: kdbxBloc,
            file: selectedFile,
            currentPassword: currentPassword,
          );

      if (!isCurrentValid) {
        if (mounted) {
          setState(() {
            _isSaving = false;
            _currentPasswordError = loc.masterPasswordChangeCurrentWrong;
          });
          _currentFocusNode.requestFocus();
        }
        return;
      }

      // 2. Perform password update and write to vault
      await MasterPasswordChangeScreen.updateMasterPassword(
        kdbxBloc: kdbxBloc,
        file: selectedFile,
        newPassword: newPassword,
        newKeyFileBytes: _newKeyFileBytes,
        removeKeyFile: _removeKeyFile,
      );

      // The vault has its new credentials from here on. Not remembering where
      // the key file is must not be reported as a failed change.
      var isKeyFileRemembered = true;
      try {
        final opened = kdbxBloc.fileForKdbxFile(selectedFile);
        final uuid = opened.fileSource.uuid;
        if (_removeKeyFile) {
          await KeyNestKeyFileStore.instance.removeReference(uuid);
        } else if (_newKeyFileBytes != null && _newKeyFileName != null) {
          await KeyNestKeyFileStore.instance.saveReference(
            vaultUuid: uuid,
            displayName: _newKeyFileName!,
            filePath: _newKeyFilePath,
            filePickerIdentifier: _newKeyFilePickerIdentifier,
            macOsBookmark: _newKeyFileMacOsBookmark,
            formatName: _newKeyFileResult?.displayName,
          );
        }
      } catch (e, stackTrace) {
        isKeyFileRemembered = false;
        _logger.warning('Could not remember the key file', e, stackTrace);
      }

      if (!mounted) {
        return;
      }

      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();

      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          keyNestStatusSnackBar(
            isKeyFileRemembered
                ? loc.masterPasswordChangeSuccess
                : loc.masterPasswordChangeSuccessKeyFileForgotten,
            duration: Duration(seconds: isKeyFileRemembered ? 2 : 6),
          ),
        );

      Navigator.of(context).pop();
    } catch (e, stackTrace) {
      _logger.severe('Failed to change master password', e, stackTrace);
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Row(
              children: [
                KeyNestTileIcon(
                  icon: KeyNestSymbols.error,
                  color: Theme.of(ctx).colorScheme.error,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(loc.masterPasswordChangeFailedTitle),
                ),
              ],
            ),
            content: Text(loc.masterPasswordChangeFailedMessage(e)),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(loc.commonOk),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFilesList = kdbxBloc.openedFilesWithSources.toList();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (openedFilesList.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(loc.changeMasterPasswordScreenTitle),
        ),
        body: _buildNoVaultsView(context),
      );
    }

    // Determine currently selected vault
    FileSource? effectiveSource = _selectedFileSource;
    if (effectiveSource == null ||
        !openedFilesList.any((e) => e.key == effectiveSource)) {
      effectiveSource = openedFilesList.first.key;
    }

    final selectedEntry = openedFilesList.firstWhere(
      (e) => e.key == effectiveSource,
      orElse: () => openedFilesList.first,
    );
    final selectedFile = selectedEntry.value;

    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text(loc.changeMasterPasswordScreenTitle),
        actions: [
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            keyNestPageInset,
            8,
            keyNestPageInset,
            24,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loc.masterPasswordChangeHeadline,
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            loc.masterPasswordChangeSubtitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: KeyNestTokens.textSecondaryFor(isDark),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Vault Selector
                    KeyNestGroupTitle(loc.masterPasswordChangeVaultGroup),
                    _buildVaultSelector(
                      openedFilesList: openedFilesList,
                      selectedSource: effectiveSource,
                    ),
                    const SizedBox(height: 24),

                    // Current Master Password
                    KeyNestGroupTitle(loc.masterPasswordChangeCurrentGroup),
                    TextFormField(
                      controller: _currentPasswordController,
                      focusNode: _currentFocusNode,
                      obscureText: _obscureCurrent,
                      enableSuggestions: false,
                      autocorrect: false,
                      enabled: !_isSaving,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) => _newFocusNode.requestFocus(),
                      decoration: InputDecoration(
                        hintText: loc.masterPasswordChangeCurrentHint,
                        suffixIcon: IconButton(
                          tooltip: _obscureCurrent
                              ? loc.textFieldShowPassword
                              : loc.textFieldHidePassword,
                          icon: Icon(
                            _obscureCurrent
                                ? KeyNestSymbols.visibility
                                : KeyNestSymbols.visibilityOff,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureCurrent = !_obscureCurrent;
                            });
                          },
                        ),
                        errorText: _currentPasswordError,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // New Master Password
                    KeyNestGroupTitle(loc.masterPasswordChangeNewGroup),
                    TextFormField(
                      controller: _newPasswordController,
                      focusNode: _newFocusNode,
                      obscureText: _obscureNew,
                      enableSuggestions: false,
                      autocorrect: false,
                      enabled: !_isSaving,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) => _confirmFocusNode.requestFocus(),
                      onChanged: (val) {
                        setState(() {
                          if (val.isEmpty) {
                            _newPasswordStrength = null;
                          } else {
                            // cost grows steeply with length; the first 100
                            // characters settle the score.
                            _newPasswordStrength = _zxcvbn.evaluate(
                              val.length > 100 ? val.substring(0, 100) : val,
                            );
                          }
                          if (_newPasswordError != null) {
                            _newPasswordError = null;
                          }
                        });
                      },
                      decoration: InputDecoration(
                        hintText: loc.masterPasswordChangeNewHint,
                        suffixIcon: IconButton(
                          tooltip: _obscureNew
                              ? loc.textFieldShowPassword
                              : loc.textFieldHidePassword,
                          icon: Icon(
                            _obscureNew
                                ? KeyNestSymbols.visibility
                                : KeyNestSymbols.visibilityOff,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureNew = !_obscureNew;
                            });
                          },
                        ),
                        errorText: _newPasswordError,
                      ),
                    ),
                    if (_newPasswordStrength != null) ...[
                      const SizedBox(height: 8),
                      PasswordStrengthDisplay(strength: _newPasswordStrength),
                    ],
                    const SizedBox(height: 24),

                    // Confirm New Master Password
                    KeyNestGroupTitle(loc.masterPasswordChangeConfirmGroup),
                    TextFormField(
                      controller: _confirmPasswordController,
                      focusNode: _confirmFocusNode,
                      obscureText: _obscureConfirm,
                      enableSuggestions: false,
                      autocorrect: false,
                      enabled: !_isSaving,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _handleSubmit(
                        kdbxBloc: kdbxBloc,
                        selectedFile: selectedFile,
                      ),
                      onChanged: (val) {
                        if (_confirmPasswordError != null) {
                          setState(() {
                            _confirmPasswordError = null;
                          });
                        }
                      },
                      decoration: InputDecoration(
                        hintText: loc.masterPasswordChangeConfirmHint,
                        suffixIcon: IconButton(
                          tooltip: _obscureConfirm
                              ? loc.textFieldShowPassword
                              : loc.textFieldHidePassword,
                          icon: Icon(
                            _obscureConfirm
                                ? KeyNestSymbols.visibility
                                : KeyNestSymbols.visibilityOff,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureConfirm = !_obscureConfirm;
                            });
                          },
                        ),
                        errorText: _confirmPasswordError,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Key File Configuration Section
                    KeyNestGroupTitle(loc.masterPasswordChangeKeyFileGroup),
                    KeyNestFieldGroup(
                      margin: EdgeInsets.zero,
                      children: [_buildKeyFile(selectedFile)],
                    ),
                    const SizedBox(height: 16),
                    KeyNestNotice(
                      icon: KeyNestSymbols.warning,
                      tone: KeyNestSemanticTone.warning,
                      message: loc.masterPasswordChangeWarning,
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: _isSaving
                          ? null
                          : () => _handleSubmit(
                              kdbxBloc: kdbxBloc,
                              selectedFile: selectedFile,
                            ),
                      child: _isSaving
                          ? const KeyNestLoader(size: 26)
                          : Text(loc.masterPasswordChangeSubmit),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    // Back must not abandon an in-flight master password change.
    return PopScope(canPop: !_isSaving, child: scaffold);
  }

  Widget _buildKeyFile(KdbxFile selectedFile) {
    final loc = context.loc;
    final credentials = selectedFile.credentials;
    final hasKeyFile =
        (credentials is KeyFileComposite && credentials.keyFile != null) ||
        _hasStoredKeyFile;
    final errorColor = Theme.of(context).colorScheme.error;
    if (hasKeyFile && !_removeKeyFile && _newKeyFileBytes == null) {
      return KeyNestSettingsTile(
        icon: KeyNestSymbols.key,
        title: loc.masterPasswordChangeKeyFileKept,
        actionWidth: 170,
        action: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton(
              onPressed: _pickNewKeyFile,
              child: Text(loc.keyFileChange),
            ),
            TextButton(
              onPressed: () => setState(() => _removeKeyFile = true),
              style: TextButton.styleFrom(foregroundColor: errorColor),
              child: Text(loc.commonRemove),
            ),
          ],
        ),
      );
    }
    if (_removeKeyFile) {
      return KeyNestSettingsTile(
        icon: KeyNestSymbols.doNotDisturbOn,
        iconColor: errorColor,
        title: loc.masterPasswordChangeKeyFileRemoved,
        actionWidth: 80,
        action: TextButton(
          onPressed: () => setState(() => _removeKeyFile = false),
          child: Text(loc.undoButtonLabel),
        ),
      );
    }
    if (_newKeyFileBytes != null) {
      final newKeyFileName = _newKeyFileName;
      return KeyNestSettingsTile(
        icon: KeyNestSymbols.key,
        title: newKeyFileName == null
            ? loc.masterPasswordChangeKeyFileNewUnnamed
            : loc.masterPasswordChangeKeyFileNew(newKeyFileName),
        subtitle: _newKeyFileResult?.displayName,
        hasIconButtonAtEnd: true,
        trailing: KeyNestRowAction(
          tooltip: loc.keyFileRemoveTooltip,
          icon: KeyNestSymbols.close,
          size: keyNestRowActionSize,
          onPressed: () => setState(() {
            _newKeyFileBytes = null;
            _newKeyFileName = null;
            _newKeyFilePath = null;
            _newKeyFileResult = null;
          }),
        ),
      );
    }
    return KeyNestSettingsTile(
      icon: KeyNestSymbols.keyOff,
      title: loc.masterPasswordChangeKeyFileNone,
      actionWidth: 140,
      action: FilledButton.tonalIcon(
        style: keyNestRowButton(context),
        onPressed: _pickNewKeyFile,
        icon: const Icon(KeyNestSymbols.add, size: 18),
        label: Text(loc.masterPasswordChangeKeyFileAdd),
      ),
    );
  }

  Widget _buildVaultSelector({
    required List<MapEntry<FileSource, KdbxFile>> openedFilesList,
    required FileSource? selectedSource,
  }) {
    final loc = context.loc;
    final theme = Theme.of(context);
    if (openedFilesList.length <= 1) {
      final entry = openedFilesList.firstOrNull;
      final vaultName =
          entry?.value.body.rootGroup.name.get() ?? loc.commonVault;
      final sourceDisplay =
          entry?.key.displayPath ??
          entry?.key.displayName ??
          loc.saveAsEntryLocalFile;

      return KeyNestFieldGroup(
        margin: EdgeInsets.zero,
        children: [
          KeyNestSettingsTile(
            icon: KeyNestSymbols.inventory2,
            title: vaultName,
            subtitleWidget: Text(
              sourceDisplay,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            trailing: KeyNestStatusLine(
              loc.masterPasswordChangeVaultActive,
              icon: KeyNestSymbols.checkCircle,
              tone: KeyNestSemanticTone.success,
            ),
          ),
        ],
      );
    }

    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<FileSource>(
              value: selectedSource,
              isExpanded: true,
              itemHeight: null,
              icon: const KeyNestTileChevron(icon: KeyNestSymbols.unfoldMore),
              borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
              items: [
                for (final entry in openedFilesList)
                  DropdownMenuItem<FileSource>(
                    value: entry.key,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          const KeyNestTileIcon(
                            icon: KeyNestSymbols.inventory2,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  entry.value.body.rootGroup.name.get() ??
                                      loc.commonVault,
                                  style: theme.textTheme.titleMedium,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  entry.key.displayPath,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
              onChanged: _isSaving ? null : _onVaultChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNoVaultsView(BuildContext context) {
    final loc = context.loc;
    return KeyNestPlaceholder(
      icon: KeyNestSymbols.lockOpen,
      title: loc.masterPasswordChangeNoVaultsTitle,
      message: loc.masterPasswordChangeNoVaultsMessage,
      action: FilledButton.icon(
        onPressed: () => SelectFileScreen.navigate(context),
        icon: const Icon(KeyNestSymbols.fileOpen, size: 20),
        label: Text(loc.masterPasswordChangeOpenVault),
      ),
    );
  }
}
