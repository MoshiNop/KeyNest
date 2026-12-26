import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/bloc/kdbx/file_source_ui.dart';
import 'package:keynest/cloud_storage/cloud_config_store.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/cloud_storage_ui.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_auth.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_provider.dart';
import 'package:keynest/cloud_storage/google_drive/google_drive_provider.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_auth.dart';
import 'package:keynest/cloud_storage/webdav/webdav_provider.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/keynest_cloud_management_screen.dart';
import 'package:keynest/ui/screens/keynest_cloud_vault_browser_screen.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';

class KeyNestCloudConnectModal extends StatefulWidget {
  const KeyNestCloudConnectModal({
    super.key,
    required this.provider,
  });

  final CloudStorageProvider provider;

  static Future<bool?> show(
    BuildContext context,
    CloudStorageProvider provider,
  ) {
    return showDialog<bool>(
      context: context,
      // A click next to the dialog must not throw away what was typed.
      barrierDismissible: provider.isAuthenticated,
      builder: (context) => KeyNestCloudConnectModal(provider: provider),
    );
  }

  @override
  State<KeyNestCloudConnectModal> createState() =>
      _KeyNestCloudConnectModalState();
}

class _KeyNestCloudConnectModalState extends State<KeyNestCloudConnectModal> {
  // WebDAV controllers
  final _urlController = TextEditingController();
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  bool _obscurePass = true;

  // Dropbox controllers
  int _dropboxAuthMode = 0; // 0 = OAuth Redirect, 1 = Personal Access Token
  final _codeController = TextEditingController();
  final _tokenController = TextEditingController();
  bool _obscurePat = true;

  // Dropbox PKCE session
  DropboxPkceSession? _pkceSession;

  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void initState() {
    super.initState();
    _loadStoredCredentials();
  }

  Future<void> _loadStoredCredentials() async {
    await CloudConfigStore.instance.load();
    if (mounted) {
      setState(() {});
    }
  }

  /// Cancel handle and completion of the running Dropbox OAuth loopback
  /// listener, if any. The listener binds a fixed local port, so it must be
  /// stopped when the modal goes away and before another session starts.
  Completer<void>? _loopbackCancel;
  Future<void>? _loopbackDone;

  /// Stops the running loopback listener and waits until its port is free.
  Future<void> _cancelDropboxLoopback() async {
    final cancel = _loopbackCancel;
    final done = _loopbackDone;
    _loopbackCancel = null;
    _loopbackDone = null;
    if (cancel != null && !cancel.isCompleted) {
      cancel.complete();
    }
    if (done != null) {
      await done;
    }
  }

  @override
  void dispose() {
    unawaited(_cancelDropboxLoopback());
    _urlController.dispose();
    _userController.dispose();
    _passController.dispose();
    _tokenController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _browseVaults(CloudStorageProvider provider) async {
    final navigator = Navigator.of(context);
    if (provider is GoogleDriveProvider || provider is DropboxProvider) {
      await navigator.push(KeyNestCloudVaultBrowserScreen.route(provider));
      if (mounted) {
        setState(() {});
      }
      return;
    }
    // Other servers have no KeyNest folder: let the user look around.
    final source = await navigator.push(
      CloudStorageSelector.route(provider, CloudStorageOpenConfig()),
    );
    if (source != null) {
      await navigator.push(CredentialsScreen.route(source.fileSource));
    }
  }

  Future<void> _connectWebDav() async {
    final loc = context.loc;
    final url = _urlController.text.trim();
    final user = _userController.text.trim();
    final pass = _passController.text;

    if (url.isEmpty || user.isEmpty || pass.isEmpty) {
      setState(
        () => _errorMessage = loc.cloudConnectFieldsMissing,
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final webDav = widget.provider as WebDavProvider;
      await webDav.connectWithCredentials(
        url: url,
        username: user,
        password: pass,
      );
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = loc.cloudConnectFailed(e);
        });
      }
    }
  }

  Future<void> _startDropboxBrowserLogin() async {
    final loc = context.loc;
    final dropbox = widget.provider as DropboxProvider;
    final effectiveKey = dropbox.configuredAppKey;

    if (effectiveKey.isEmpty) {
      setState(() {
        _errorMessage = loc.cloudConnectNotConfigured;
        _successMessage = null;
      });
      return;
    }

    try {
      // A previous attempt may still be listening for its (now stale) session.
      await _cancelDropboxLoopback();
      final redirect = dropbox.configuredRedirectUri;
      _pkceSession = dropbox.createPkceSession(
        appKey: effectiveKey,
        redirectUri: redirect,
      );
      await DialogUtils.openUrl(_pkceSession!.authorizeUrl.toString());

      // If a loopback redirect URI is configured on desktop, start listening in background
      if (redirect != null &&
          (redirect.startsWith('http://127.0.0.1') ||
              redirect.startsWith('http://localhost'))) {
        final uri = Uri.parse(redirect);
        final port = uri.port != 0 ? uri.port : 8080;
        final cancel = Completer<void>();
        final capture = dropbox.authService.captureLoopbackRedirect(
          port: port,
          session: _pkceSession!,
          cancelSignal: cancel.future,
        );
        _loopbackCancel = cancel;
        _loopbackDone = capture.then<void>((_) {}, onError: (_) {});
        unawaited(
          capture
              .then((code) async {
                if (code != null && mounted && !cancel.isCompleted) {
                  _codeController.text = code;
                  await _connectDropbox();
                }
              })
              .catchError((_) {}),
        );
      }

      if (mounted) {
        setState(() {
          _errorMessage = null;
          _successMessage = loc.cloudConnectDropboxOpened;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = loc.cloudConnectDropboxLaunchFailed(e);
          _successMessage = null;
        });
      }
    }
  }

  Future<void> _connectDropbox() async {
    final loc = context.loc;
    final dropbox = widget.provider as DropboxProvider;
    if (_dropboxAuthMode == 0) {
      final rawInput = _codeController.text.trim();

      if (rawInput.isEmpty) {
        // If code field is empty, launch the browser flow first
        await _startDropboxBrowserLogin();
        return;
      }

      // Auto-extract code if the user pasted the entire redirected URL or code
      String code;
      try {
        code = DropboxAuthService.extractCodeOrUrl(
          rawInput,
          session: _pkceSession,
        );
      } on DropboxAuthException catch (e) {
        setState(() {
          _errorMessage = loc.cloudConnectDropboxCancelled(e.message);
          _successMessage = null;
        });
        return;
      }

      setState(() {
        _isLoading = true;
        _errorMessage = null;
        _successMessage = null;
      });

      try {
        final effectiveKey = dropbox.configuredAppKey;
        if (effectiveKey.isEmpty) {
          throw ArgumentError(loc.cloudConnectNotConfigured);
        }

        _pkceSession ??= dropbox.createPkceSession(
          appKey: effectiveKey,
        );

        await dropbox.completePkceAuth(
          session: _pkceSession!,
          code: code,
        );
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.cloudConnectSuccess('Dropbox')),
              duration: const Duration(seconds: 2),
            ),
          );
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop(true);
          }
        }
      } catch (e) {
        if (mounted) {
          String msg = loc.cloudConnectDropboxFailed(e);
          if (e.toString().contains('invalid_grant')) {
            msg = loc.cloudConnectDropboxCodeExpired;
          }
          setState(() {
            _isLoading = false;
            _errorMessage = msg;
            _successMessage = null;
          });
        }
      }
    } else {
      final token = _tokenController.text.trim();
      if (token.isEmpty) {
        setState(
          () => _errorMessage = loc.cloudConnectDropboxTokenMissing,
        );
        return;
      }

      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      try {
        await dropbox.connectWithAccessToken(token);
        if (mounted) {
          Navigator.of(context).pop(true);
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _errorMessage = loc.cloudConnectDropboxTokenFailed(e);
          });
        }
      }
    }
  }

  Future<void> _connectGoogleDrive() async {
    final loc = context.loc;
    final google = widget.provider as GoogleDriveProvider;

    // Check platform-specific required configuration automatically from application config
    if (KeyNestPlatform.isWindows || KeyNestPlatform.isLinux) {
      final desktopId =
          CloudConfigStore.instance.effectiveGoogleDesktopClientId;
      if (desktopId.isEmpty) {
        setState(() {
          _errorMessage = loc.cloudConnectNotConfigured;
          _successMessage = null;
        });
        return;
      }
      final err = CloudConfigStore.validateGoogleClientId(
        desktopId,
        required: false,
      );
      if (err != null) {
        setState(() {
          _errorMessage = loc.cloudConnectNotConfigured;
          _successMessage = null;
        });
        return;
      }
    } else if (KeyNestPlatform.isAndroid) {
      final webId = CloudConfigStore.instance.effectiveGoogleWebClientId;
      if (webId.isEmpty) {
        setState(() {
          _errorMessage = loc.cloudConnectNotConfigured;
          _successMessage = null;
        });
        return;
      }
      final err = CloudConfigStore.validateGoogleClientId(
        webId,
        required: false,
      );
      if (err != null) {
        setState(() {
          _errorMessage = loc.cloudConnectNotConfigured;
          _successMessage = null;
        });
        return;
      }
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      final success = await google.tokenSource.signIn();
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
      if (success) {
        google.isAuthorized = true;
        google.onAuthChanged?.call();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.cloudConnectSuccess('Google Drive')),
              duration: const Duration(seconds: 2),
            ),
          );
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop(true);
          }
        }
      } else {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _errorMessage = loc.cloudConnectGoogleCancelled;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        String msg = e.toString();
        if (e is GoogleDriveAuthException) {
          msg = e.message;
        } else if (msg.contains('ApiException: 10') || msg.contains(': 10:')) {
          msg = loc.cloudConnectGoogleError10('com.moshinop.keynest');
        } else if (msg.contains('12500')) {
          msg = loc.cloudConnectGoogleError12500;
        } else if (e.toString().contains('serverClientId must be provided') ||
            e.toString().contains('KEYNEST_GOOGLE_WEB_CLIENT_ID') ||
            e.toString().contains('Google Web Client ID is not configured') ||
            e.toString().contains('KEYNEST_GOOGLE_DESKTOP_CLIENT_ID') ||
            e.toString().contains(
              'Google Desktop Client ID is not configured',
            )) {
          msg = loc.cloudConnectNotConfigured;
        }
        setState(() {
          _isLoading = false;
          _errorMessage = msg;
        });
      }
    }
  }

  Future<void> _disconnectGoogleDrive() async {
    final loc = context.loc;
    final google = widget.provider as GoogleDriveProvider;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _successMessage = null;
    });
    try {
      await google.logout();
      if (mounted) {
        setState(() {
          _isLoading = false;
          _successMessage = loc.cloudConnectGoogleDisconnected;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = loc.cloudConnectDisconnectFailed(
            'Google Drive',
            e,
          );
        });
      }
    }
  }

  Future<void> _disconnectDropbox() async {
    final loc = context.loc;
    final dropbox = widget.provider as DropboxProvider;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _successMessage = null;
    });
    try {
      await dropbox.logout();
      if (mounted) {
        setState(() {
          _isLoading = false;
          _successMessage = loc.cloudConnectDropboxDisconnected;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = loc.cloudConnectDisconnectFailed('Dropbox', e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);

    final provider = widget.provider;
    final isWebDav = provider is WebDavProvider;
    final isDropbox = provider is DropboxProvider;
    final isGoogle = provider is GoogleDriveProvider;
    final isConnected = provider.isAuthenticated;

    final Color iconColor;
    final String title;
    final String subtitle;

    if (isWebDav) {
      iconColor = KeyNestTokens.webDav;
      title = loc.cloudConnectTitle('WebDAV / Nextcloud');
      subtitle = loc.cloudConnectWebDavSubtitle;
    } else if (isDropbox) {
      iconColor = KeyNestTokens.dropbox;
      title = loc.cloudConnectTitle('Dropbox');
      subtitle = loc.cloudConnectDropboxSubtitle;
    } else if (isGoogle) {
      iconColor = KeyNestTokens.googleDrive;
      title = loc.cloudConnectTitle('Google Drive');
      subtitle = loc.cloudConnectGoogleSubtitle;
    } else {
      iconColor = theme.colorScheme.primary;
      title = loc.cloudConnectTitle(provider.displayName);
      subtitle = loc.cloudConnectOtherSubtitle(provider.displayName);
    }

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540, maxHeight: 720),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              KeyNestPanelHeader(
                title: title,
                message: subtitle,
                icon: provider.displayIcon.iconData.widget(
                  color: iconColor,
                  size: 20,
                ),
                iconColor: iconColor,
                onClose: () => Navigator.of(context).pop(false),
              ),
              const SizedBox(height: 20),

              // Scrollable content body
              Flexible(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_errorMessage != null) ...[
                        KeyNestNotice(
                          isInset: true,
                          message: _errorMessage!,
                          icon: KeyNestSymbols.error,
                          tone: KeyNestSemanticTone.error,
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (_successMessage != null) ...[
                        KeyNestNotice(
                          isInset: true,
                          message: _successMessage!,
                          icon: KeyNestSymbols.checkCircleFilled,
                          tone: KeyNestSemanticTone.success,
                        ),
                        const SizedBox(height: 16),
                      ],

                      if (isConnected) ...[
                        _buildConnectedView(
                          context,
                          provider,
                          isGoogle,
                          isDropbox,
                        ),
                      ] else ...[
                        // WebDAV Form
                        if (isWebDav) ...[
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              _buildPresetChip(
                                'Nextcloud',
                                'https://your-domain.com/remote.php/dav/files/user/',
                              ),
                              _buildPresetChip(
                                'ownCloud',
                                'https://your-domain.com/remote.php/webdav/',
                              ),
                              _buildPresetChip(
                                'pCloud',
                                'https://webdav.pcloud.com/',
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _urlController,
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.url,
                            decoration: InputDecoration(
                              labelText: loc.cloudConnectWebDavUrl,
                              hintText:
                                  'https://cloud.example.com/remote.php/webdav/',
                              prefixIcon: const Icon(
                                KeyNestSymbols.link,
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _userController,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: loc.cloudConnectWebDavUser,
                              prefixIcon: const Icon(
                                KeyNestSymbols.person,
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _passController,
                            onSubmitted: (_) =>
                                _isLoading ? null : _connectWebDav(),
                            obscureText: _obscurePass,
                            enableSuggestions: false,
                            autocorrect: false,
                            decoration: InputDecoration(
                              labelText: loc.cloudConnectWebDavPassword,
                              prefixIcon: const Icon(
                                KeyNestSymbols.lock,
                                size: 20,
                              ),
                              suffixIcon: IconButton(
                                tooltip: _obscurePass
                                    ? loc.cloudConnectShowPassword
                                    : loc.cloudConnectHidePassword,
                                icon: Icon(
                                  _obscurePass
                                      ? KeyNestSymbols.visibility
                                      : KeyNestSymbols.visibilityOff,
                                  size: 20,
                                ),
                                onPressed: () => setState(
                                  () => _obscurePass = !_obscurePass,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            icon: _isLoading
                                ? const KeyNestLoader(size: 22)
                                : const Icon(KeyNestSymbols.check, size: 18),
                            label: Text(loc.cloudConnectWebDavButton),
                            onPressed: _isLoading ? null : _connectWebDav,
                          ),
                        ] else if (isDropbox) ...[
                          KeyNestSegmentedControl<int>(
                            options: [
                              (
                                value: 0,
                                label: loc.cloudConnectDropboxModeBrowser,
                                icon: null,
                              ),
                              (
                                value: 1,
                                label: loc.cloudConnectDropboxModeToken,
                                icon: null,
                              ),
                            ],
                            selected: _dropboxAuthMode,
                            onChanged: (mode) =>
                                setState(() => _dropboxAuthMode = mode),
                          ),
                          const SizedBox(height: 16),

                          if (_dropboxAuthMode == 0) ...[
                            if (_pkceSession == null) ...[
                              if ((widget.provider as DropboxProvider)
                                  .configuredAppKey
                                  .isEmpty) ...[
                                KeyNestNotice(
                                  isInset: true,
                                  icon: KeyNestSymbols.warning,
                                  tone: KeyNestSemanticTone.warning,
                                  message: loc.cloudConnectNotConfigured,
                                ),
                              ] else ...[
                                KeyNestNotice(
                                  isInset: true,
                                  icon: KeyNestSymbols.shield,
                                  title: loc.cloudConnectDropboxInfoTitle,
                                  message: loc.cloudConnectDropboxInfoMessage,
                                ),
                                const SizedBox(height: 16),
                                FilledButton.icon(
                                  icon: _isLoading
                                      ? const KeyNestLoader(size: 22)
                                      : const Icon(
                                          KeyNestSymbols.openInBrowser,
                                          size: 18,
                                        ),
                                  label: Text(loc.cloudConnectDropboxButton),
                                  onPressed: _isLoading
                                      ? null
                                      : _startDropboxBrowserLogin,
                                ),
                              ],
                            ] else ...[
                              KeyNestNotice(
                                isInset: true,
                                icon: KeyNestSymbols.openInBrowser,
                                title: loc.cloudConnectDropboxStepsTitle,
                                message: loc.cloudConnectDropboxSteps,
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _codeController,
                                onSubmitted: (_) =>
                                    _isLoading ? null : _connectDropbox(),
                                autofocus: true,
                                decoration: InputDecoration(
                                  labelText: loc.cloudConnectDropboxCode,
                                  hintText: loc.cloudConnectDropboxCodeHint,
                                  prefixIcon: const Icon(
                                    KeyNestSymbols.key,
                                    size: 20,
                                  ),
                                  suffixIcon: IconButton(
                                    tooltip: loc.cloudConnectPaste,
                                    icon: const Icon(
                                      KeyNestSymbols.contentPaste,
                                      size: 18,
                                    ),
                                    onPressed: () async {
                                      final data = await Clipboard.getData(
                                        Clipboard.kTextPlain,
                                      );
                                      if (data?.text != null &&
                                          data!.text!.trim().isNotEmpty) {
                                        _codeController.text = data.text!
                                            .trim();
                                        setState(() {});
                                      }
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              OverflowBar(
                                alignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  TextButton.icon(
                                    icon: const Icon(
                                      KeyNestSymbols.openInBrowser,
                                      size: 16,
                                    ),
                                    label: Text(loc.cloudConnectReopenBrowser),
                                    onPressed: () => DialogUtils.openUrl(
                                      _pkceSession!.authorizeUrl.toString(),
                                    ),
                                  ),
                                  TextButton(
                                    child: Text(loc.cloudConnectStartOver),
                                    onPressed: () {
                                      setState(() {
                                        _pkceSession = null;
                                        _codeController.clear();
                                        _errorMessage = null;
                                      });
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                icon: _isLoading
                                    ? const KeyNestLoader(size: 22)
                                    : const Icon(
                                        KeyNestSymbols.checkCircleFilled,
                                        size: 18,
                                      ),
                                label: Text(loc.cloudConnectComplete),
                                onPressed: _isLoading ? null : _connectDropbox,
                              ),
                            ],
                          ] else ...[
                            KeyNestNotice(
                              isInset: true,
                              message: loc.cloudConnectDropboxTokenInfo,
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: _tokenController,
                              onSubmitted: (_) =>
                                  _isLoading ? null : _connectDropbox(),
                              obscureText: _obscurePat,
                              enableSuggestions: false,
                              autocorrect: false,
                              decoration: InputDecoration(
                                labelText: loc.cloudConnectDropboxToken,
                                hintText: 'sl.u...',
                                prefixIcon: const Icon(
                                  KeyNestSymbols.key,
                                  size: 20,
                                ),
                                suffixIcon: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      tooltip: _obscurePat
                                          ? loc.cloudConnectShowToken
                                          : loc.cloudConnectHideToken,
                                      icon: Icon(
                                        _obscurePat
                                            ? KeyNestSymbols.visibility
                                            : KeyNestSymbols.visibilityOff,
                                        size: 18,
                                      ),
                                      onPressed: () => setState(
                                        () => _obscurePat = !_obscurePat,
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: loc.cloudConnectPaste,
                                      icon: const Icon(
                                        KeyNestSymbols.contentPaste,
                                        size: 18,
                                      ),
                                      onPressed: () async {
                                        final data = await Clipboard.getData(
                                          Clipboard.kTextPlain,
                                        );
                                        if (data?.text != null &&
                                            data!.text!.trim().isNotEmpty) {
                                          _tokenController.text = data.text!
                                              .trim();
                                          setState(() {});
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                icon: const Icon(
                                  KeyNestSymbols.openInNew,
                                  size: 14,
                                ),
                                label: Text(loc.cloudConnectDropboxConsole),
                                onPressed: () => DialogUtils.openUrl(
                                  'https://www.dropbox.com/developers/apps',
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            FilledButton.icon(
                              icon: _isLoading
                                  ? const KeyNestLoader(size: 22)
                                  : const Icon(KeyNestSymbols.check, size: 18),
                              label: Text(loc.cloudConnectDropboxTokenButton),
                              onPressed: _isLoading ? null : _connectDropbox,
                            ),
                          ],
                        ] else if (isGoogle) ...[
                          KeyNestNotice(
                            isInset: true,
                            icon: KeyNestSymbols.cloudSync,
                            title: loc.cloudConnectGoogleInfoTitle,
                            message: loc.cloudConnectGoogleInfoMessage,
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            icon: _isLoading
                                ? const KeyNestLoader(size: 22)
                                : const Icon(
                                    KeyNestSymbols.login,
                                    size: 18,
                                  ),
                            label: Text(loc.cloudConnectTitle('Google Drive')),
                            onPressed: _isLoading ? null : _connectGoogleDrive,
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Action buttons footer - aligned consistently
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (isConnected)
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: Text(loc.doneButtonLabel),
                    )
                  else
                    TextButton(
                      onPressed: _isLoading
                          ? null
                          : () => Navigator.of(context).pop(false),
                      child: Text(loc.cancel),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPresetChip(String label, String urlTemplate) {
    return ActionChip(
      label: Text(label),
      onPressed: () {
        setState(() {
          _urlController.text = urlTemplate;
        });
      },
    );
  }

  Widget _buildConnectedView(
    BuildContext context,
    CloudStorageProvider provider,
    bool isGoogle,
    bool isDropbox,
  ) {
    final loc = context.loc;
    String? accountEmail;
    String? accountDisplayName;
    if (isGoogle) {
      final g = provider as GoogleDriveProvider;
      accountEmail = g.connectedAccountEmail;
      accountDisplayName = g.connectedDisplayName;
    } else if (isDropbox) {
      final d = provider as DropboxProvider;
      accountEmail = d.connectedAccountEmail;
      accountDisplayName = d.connectedDisplayName;
    }

    final hasAccountInfo =
        (accountEmail != null && accountEmail.isNotEmpty) ||
        (accountDisplayName != null && accountDisplayName.isNotEmpty);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KeyNestInsetPanel(
          children: [
            KeyNestSettingsTile(
              icon: KeyNestSymbols.checkCircleFilled,
              iconColor: KeyNestSemanticTone.success.accent(context),
              title: loc.cloudConnectConnectedTo(provider.displayName),
              subtitle: [
                if (hasAccountInfo)
                  [
                    if (accountDisplayName != null &&
                        accountDisplayName.isNotEmpty)
                      accountDisplayName,
                    if (accountEmail != null && accountEmail.isNotEmpty)
                      accountEmail,
                  ].join(' • '),
                isGoogle
                    ? loc.cloudConnectStorageLocation(
                        'KeyNest/',
                        'Google Drive',
                      )
                    : (isDropbox
                          ? loc.cloudConnectStorageLocation(
                              '/KeyNest/',
                              'Dropbox',
                            )
                          : loc.cloudConnectReady),
              ].join('\n'),
            ),
            KeyNestSettingsTile(
              icon: KeyNestSymbols.linkOff,
              title: loc.cloudConnectDisconnect,
              isDestructive: true,
              isBusy: _isLoading,
              trailing: const SizedBox.shrink(),
              onTap: _isLoading
                  ? null
                  : () {
                      if (isGoogle) {
                        _disconnectGoogleDrive();
                      } else if (isDropbox) {
                        _disconnectDropbox();
                      } else {
                        provider.logout().then((_) {
                          if (mounted) {
                            setState(() {});
                          }
                        });
                      }
                    },
            ),
          ],
        ),
        const SizedBox(height: 24),
        KeyNestGroupTitle(loc.cloudConnectManagementTitle),
        KeyNestInsetPanel(
          children: [
            KeyNestSettingsTile(
              icon: KeyNestSymbols.syncAlt,
              title: loc.cloudConnectManageSync,
              subtitle: loc.cloudConnectManageSyncSubtitle,
              onTap: () async {
                await Navigator.of(context).push(
                  KeyNestCloudManagementScreen.route(provider),
                );
                // The account can be disconnected there.
                if (mounted) {
                  setState(() {});
                }
              },
            ),
            KeyNestSettingsTile(
              icon: KeyNestSymbols.cloudDownload,
              title: loc.cloudConnectBrowse,
              subtitle: loc.cloudConnectBrowseSubtitle,
              onTap: () => _browseVaults(provider),
            ),
          ],
        ),
      ],
    );
  }
}
