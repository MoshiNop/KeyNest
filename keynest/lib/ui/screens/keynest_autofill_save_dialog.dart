// ignore_for_file: implementation_imports
import 'package:autofill_service/autofill_service.dart';
import 'package:autofill_shared/credential_matcher.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:logging/logging.dart';

final _logger = Logger('keynest_autofill_save_dialog');

enum SaveMode {
  saveNew,
  updateExisting,
}

class SaveCandidateMatch {
  SaveCandidateMatch({
    required this.entry,
    required this.file,
    required this.title,
    required this.username,
    required this.vaultName,
    required this.folderName,
    required this.hasExactUsernameMatch,
    this.quality,
  });

  final KdbxEntry entry;
  final KdbxFile file;
  final String title;
  final String username;
  final String vaultName;
  final String folderName;
  final bool hasExactUsernameMatch;
  final CredentialMatchQuality? quality;
}

class KeyNestAutofillSaveDialog extends StatefulWidget {
  const KeyNestAutofillSaveDialog({
    super.key,
    required this.kdbxBloc,
    required this.pendingSave,
    this.onDismiss,
  });

  final KdbxBloc kdbxBloc;
  final PendingSaveRequest pendingSave;
  final VoidCallback? onDismiss;

  static bool _isShowing = false;

  static Future<void> checkAndShow(
    BuildContext context,
    KdbxBloc kdbxBloc,
  ) async {
    if (_isShowing) {
      return;
    }
    try {
      final saveRequest = await AutofillService().getPendingSaveRequest();
      if (saveRequest != null &&
          (saveRequest.password.isNotEmpty ||
              saveRequest.username.isNotEmpty)) {
        if (!context.mounted) {
          return;
        }
        _isShowing = true;
        try {
          await showDialog<void>(
            context: context,
            barrierDismissible: false,
            builder: (ctx) => KeyNestAutofillSaveDialog(
              kdbxBloc: kdbxBloc,
              pendingSave: saveRequest,
              onDismiss: () => Navigator.of(ctx).pop(),
            ),
          );
        } finally {
          _isShowing = false;
        }
      }
    } catch (e, stack) {
      _logger.warning('Failed to check pending save request', e, stack);
    }
  }

  @override
  State<KeyNestAutofillSaveDialog> createState() =>
      _KeyNestAutofillSaveDialogState();
}

class _KeyNestAutofillSaveDialogState extends State<KeyNestAutofillSaveDialog> {
  bool _obscurePassword = true;
  bool _isSaving = false;
  String? _saveError;
  late TextEditingController _titleController;
  late TextEditingController _usernameController;
  late TextEditingController _passwordController;
  late TextEditingController _urlController;

  List<SaveCandidateMatch> _candidates = [];
  SaveCandidateMatch? _selectedCandidate;
  SaveMode _saveMode = SaveMode.saveNew;

  KdbxFile? _destinationFile;
  KdbxGroup? _destinationGroup;

  @override
  void initState() {
    super.initState();
    final save = widget.pendingSave;
    final domain = save.webDomain.trim();
    final pkg = save.packageName.trim();

    final targetDisplay = domain.isNotEmpty
        ? domain
        : (pkg.isNotEmpty ? _formatPackage(pkg) : 'New Login');

    _titleController = TextEditingController(text: targetDisplay);
    _usernameController = TextEditingController(text: save.username);
    _passwordController = TextEditingController(text: save.password);
    _urlController = TextEditingController(
      text: domain.isNotEmpty ? 'https://$domain' : '',
    );

    _candidates = _findCandidateMatches();

    if (_candidates.isNotEmpty) {
      final exactMatch = _candidates.firstWhereOrNull(
        (c) => c.hasExactUsernameMatch,
      );
      if (exactMatch != null) {
        // Known account on this domain with identical username/email
        _saveMode = SaveMode.updateExisting;
        _selectedCandidate = exactMatch;
      } else {
        // Multiple entries or new registration with different username/email:
        // Do NOT automatically overwrite an entry based only on domain match!
        _saveMode = SaveMode.saveNew;
        _selectedCandidate = _candidates.first;
      }
    } else {
      _saveMode = SaveMode.saveNew;
      _selectedCandidate = null;
    }

    _destinationFile =
        KeyNestVaultScope.instance.getSelectedVault(widget.kdbxBloc) ??
        widget.kdbxBloc.openedFilesKdbx.firstOrNull;
    _destinationGroup =
        KeyNestVaultScope.instance.getCurrentFolder(widget.kdbxBloc) ??
        _destinationFile?.body.rootGroup;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  String _formatPackage(String pkg) {
    final parts = pkg.split('.');
    if (parts.length >= 2) {
      final name = parts.last;
      return name[0].toUpperCase() + name.substring(1);
    }
    return pkg;
  }

  List<SaveCandidateMatch> _findCandidateMatches() {
    final save = widget.pendingSave;
    final requests = <CredentialRequest>[];
    final cleanDomain = save.webDomain.trim();
    if (cleanDomain.isNotEmpty) {
      requests.add(CredentialRequest.web('https://$cleanDomain'));
      if (cleanDomain.startsWith('www.')) {
        requests.add(
          CredentialRequest.web('https://${cleanDomain.substring(4)}'),
        );
      }
    }
    if (save.packageName.trim().isNotEmpty) {
      requests.add(CredentialRequest.application(save.packageName.trim()));
    }

    if (requests.isEmpty) {
      return [];
    }

    final candidates = <SaveCandidateMatch>[];
    final cleanInputUser = save.username.trim().toLowerCase();

    for (final file in widget.kdbxBloc.openedFilesKdbx) {
      final vaultName = KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, file);
      for (final entry in file.body.rootGroup.getAllEntries()) {
        if (entry.isInRecycleBin()) {
          continue;
        }

        final quality = CredentialMatcher.instance.matchBest(
          requests,
          entry.autofillUrls,
        );

        bool matchesOrigin = quality != null;
        if (!matchesOrigin && cleanDomain.isNotEmpty) {
          final entryUrl =
              entry.getString(KdbxKeyCommon.URL)?.getText()?.trim() ?? '';
          if (entryUrl.isNotEmpty) {
            final parsedHost = Uri.tryParse(entryUrl)?.host.toLowerCase() ?? '';
            final cleanHost = parsedHost.startsWith('www.')
                ? parsedHost.substring(4)
                : parsedHost;
            final targetHost = cleanDomain.startsWith('www.')
                ? cleanDomain.substring(4)
                : cleanDomain;
            if (cleanHost.isNotEmpty &&
                (cleanHost == targetHost ||
                    cleanHost.endsWith('.$targetHost') ||
                    targetHost.endsWith('.$cleanHost'))) {
              matchesOrigin = true;
            }
          }
        }

        if (matchesOrigin) {
          final entryUser =
              entry.getString(KdbxKeyCommon.USER_NAME)?.getText()?.trim() ?? '';
          final entryTitle =
              entry.getString(KdbxKeyCommon.TITLE)?.getText()?.trim() ?? '';
          final folderName =
              (entry.parent == null || entry.parent == file.body.rootGroup)
              ? 'Root Folder'
              : (entry.parent?.name.get() ?? 'Root Folder');

          final hasExactUser =
              cleanInputUser.isNotEmpty &&
              entryUser.toLowerCase() == cleanInputUser;

          candidates.add(
            SaveCandidateMatch(
              entry: entry,
              file: file,
              title: entryTitle.isNotEmpty
                  ? entryTitle
                  : (cleanDomain.isNotEmpty ? cleanDomain : 'Saved Login'),
              username: entryUser,
              vaultName: vaultName,
              folderName: folderName,
              hasExactUsernameMatch: hasExactUser,
              quality: quality,
            ),
          );
        }
      }
    }

    // Sort: exact username match first, then alphabetically by title
    candidates.sort((a, b) {
      if (a.hasExactUsernameMatch && !b.hasExactUsernameMatch) {
        return -1;
      }
      if (!a.hasExactUsernameMatch && b.hasExactUsernameMatch) {
        return 1;
      }
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });

    return candidates;
  }

  Future<void> _handleSave() async {
    setState(() {
      _isSaving = true;
      _saveError = null;
    });

    KdbxEntry? createdEntry;
    KdbxFile? createdInFile;
    var savedSuccessfully = false;

    try {
      if (_saveMode == SaveMode.updateExisting) {
        if (_selectedCandidate == null) {
          throw StateError('Please select an entry to update.');
        }

        final entry = _selectedCandidate!.entry;
        final file = _selectedCandidate!.file;

        // Archive previous state into entry history before updating password
        if (entry.parent != null) {
          entry.history.add(
            entry.cloneInto(entry.parent!, toHistoryEntry: true),
          );
        }

        entry.setString(
          KdbxKeyCommon.PASSWORD,
          ProtectedValue.fromString(_passwordController.text),
        );
        // The form shows the username of the entry and does not let the user
        // change it, so only fill it in where there is none.
        if (_selectedCandidate!.username.trim().isEmpty &&
            _usernameController.text.trim().isNotEmpty) {
          entry.setString(
            KdbxKeyCommon.USER_NAME,
            PlainValue(_usernameController.text.trim()),
          );
        }
        entry.times.lastModificationTime.set(DateTime.now().toUtc());

        await widget.kdbxBloc.saveFile(file);
      } else {
        // CREATE new entry in the chosen destination vault and folder
        final file =
            _destinationFile ?? widget.kdbxBloc.openedFilesKdbx.firstOrNull;
        if (file == null) {
          throw StateError('No open vault available to save credential.');
        }

        final group = _destinationGroup ?? file.body.rootGroup;
        final newEntry = widget.kdbxBloc.createEntry(
          file: file,
          group: group,
        );
        createdEntry = newEntry;
        createdInFile = file;

        if (_titleController.text.trim().isNotEmpty) {
          newEntry.setString(
            KdbxKeyCommon.TITLE,
            PlainValue(_titleController.text.trim()),
          );
        }
        if (_usernameController.text.trim().isNotEmpty) {
          newEntry.setString(
            KdbxKeyCommon.USER_NAME,
            PlainValue(_usernameController.text.trim()),
          );
        }
        if (_passwordController.text.isNotEmpty) {
          newEntry.setString(
            KdbxKeyCommon.PASSWORD,
            ProtectedValue.fromString(_passwordController.text),
          );
        }
        if (_urlController.text.trim().isNotEmpty) {
          newEntry.setString(
            KdbxKeyCommon.URL,
            PlainValue(_urlController.text.trim()),
          );
        }

        newEntry.times.creationTime.set(DateTime.now().toUtc());
        newEntry.times.lastModificationTime.set(DateTime.now().toUtc());

        await widget.kdbxBloc.saveFile(file);
      }

      await AutofillService().clearPendingSaveRequest();
      savedSuccessfully = true;
    } catch (e, stack) {
      _logger.warning('Failed to save autofill credential', e, stack);
      if (createdEntry != null && createdInFile != null) {
        try {
          createdInFile.deletePermanently(createdEntry);
        } catch (_) {}
      }
      if (mounted) {
        setState(() {
          _saveError = 'Failed to save credential: $e';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
        if (savedSuccessfully) {
          widget.onDismiss?.call();
        }
      }
    }
  }

  Future<void> _handleDiscard() async {
    try {
      await AutofillService().clearPendingSaveRequest();
    } catch (e) {
      _logger.warning('Failed to clear pending save request', e);
    }
    widget.onDismiss?.call();
  }

  Future<void> _pickDestination() async {
    final dest = await KeyNestDestinationPickerSheet.show(
      context,
      initialFile: _destinationFile,
      initialGroup: _destinationGroup,
    );
    if (dest != null && mounted) {
      setState(() {
        _destinationFile = dest.file;
        _destinationGroup = dest.group;
      });
    }
  }

  Widget _buildPasswordField(String label) => TextField(
    controller: _passwordController,
    obscureText: _obscurePassword,
    enableSuggestions: false,
    autocorrect: false,
    decoration: InputDecoration(
      labelText: label,
      suffixIcon: Padding(
        padding: const EdgeInsets.only(right: 4),
        child: IconButton(
          tooltip: _obscurePassword ? 'Show password' : 'Hide password',
          icon: Icon(
            _obscurePassword
                ? KeyNestSymbols.visibilityOff
                : KeyNestSymbols.visibility,
            size: 20,
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondary = theme.colorScheme.onSurfaceVariant;
    final isUpdate = _saveMode == SaveMode.updateExisting;
    const fieldGap = SizedBox(height: 16);

    return Dialog(
      insetPadding: KeyNestDialogDefaults.insetPadding,
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  KeyNestShapeIcon(
                    icon: isUpdate
                        ? KeyNestSymbols.publishedWithChanges
                        : KeyNestSymbols.bookmarkAdd,
                    size: 56,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isUpdate ? 'Update Login' : 'Save Login Offer',
                          style: theme.dialogTheme.titleTextStyle,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.pendingSave.webDomain.isNotEmpty
                              ? widget.pendingSave.webDomain
                              : (widget.pendingSave.packageName.isNotEmpty
                                    ? _formatPackage(
                                        widget.pendingSave.packageName,
                                      )
                                    : 'KeyNest Vault'),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: secondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              if (_candidates.isNotEmpty) ...[
                KeyNestSegmentedControl<SaveMode>(
                  selected: _saveMode,
                  onChanged: (mode) => setState(() {
                    _saveMode = mode;
                    if (mode == SaveMode.updateExisting) {
                      _selectedCandidate ??= _candidates.first;
                    }
                  }),
                  options: [
                    (
                      value: SaveMode.saveNew,
                      label: 'Save as New',
                      icon: KeyNestSymbols.addCircle,
                    ),
                    (
                      value: SaveMode.updateExisting,
                      label: _candidates.length > 1
                          ? 'Update Existing (${_candidates.length})'
                          : 'Update Existing',
                      icon: KeyNestSymbols.sync,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],

              if (isUpdate) ...[
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    _candidates.length > 1
                        ? 'Select which entry to update:'
                        : 'Entry to update:',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: secondary,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 232),
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const ClampingScrollPhysics(),
                    itemCount: _candidates.length,
                    itemBuilder: (context, index) => _buildCandidate(
                      theme,
                      _candidates[index],
                      KeyNestSegment.of(index, _candidates.length),
                    ),
                  ),
                ),
                fieldGap,
                _buildPasswordField('New Password'),
              ] else ...[
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title / Service',
                  ),
                ),
                fieldGap,
                TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username or Email',
                  ),
                ),
                fieldGap,
                _buildPasswordField('Password'),
                fieldGap,
                _buildDestinationPicker(theme, isDark),
              ],

              if (_saveError != null) ...[
                fieldGap,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      KeyNestSymbols.error,
                      size: 20,
                      color: theme.colorScheme.error,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _saveError!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 24),
              OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: 8,
                overflowSpacing: 8,
                children: [
                  TextButton(
                    onPressed: _isSaving ? null : _handleDiscard,
                    child: const Text('Discard'),
                  ),
                  FilledButton(
                    style: _isSaving ? keyNestBusyButton(context) : null,
                    onPressed: _isSaving ? null : _handleSave,
                    child: _isSaving
                        ? const KeyNestButtonLoader()
                        : Text(isUpdate ? 'Update Entry' : 'Save as New'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCandidate(
    ThemeData theme,
    SaveCandidateMatch candidate,
    KeyNestSegment segment,
  ) {
    final isDark = theme.brightness == Brightness.dark;
    final colors = theme.colorScheme;
    final isSelected = candidate == _selectedCandidate;
    final radius = segment.radius(KeyNestTokens.radiusCompact);
    return Padding(
      padding: const EdgeInsets.only(bottom: KeyNestTokens.segmentGap),
      child: Material(
        color: isSelected
            ? KeyNestTokens.selection(isDark)
            : KeyNestTokens.segment(isDark),
        borderRadius: radius,
        child: InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() {
              _selectedCandidate = candidate;
            });
          },
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? KeyNestSymbols.radioButtonChecked
                      : KeyNestSymbols.radioButtonUnchecked,
                  size: 22,
                  color: isSelected ? colors.primary : colors.onSurfaceVariant,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              candidate.title,
                              style: theme.textTheme.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (candidate.hasExactUsernameMatch) ...[
                            const SizedBox(width: 8),
                            Text(
                              'Match',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: colors.primary,
                              ),
                            ),
                          ],
                        ],
                      ),
                      Text(
                        candidate.username.isNotEmpty
                            ? candidate.username
                            : '(No username)',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${candidate.vaultName} • ${candidate.folderName}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDestinationPicker(ThemeData theme, bool isDark) {
    final file =
        _destinationFile ?? widget.kdbxBloc.openedFilesKdbx.firstOrNull;
    final vaultName = file != null
        ? KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, file)
        : 'Vault';
    final group = _destinationGroup ?? file?.body.rootGroup;
    final folderName = (group == null || group.parent == null)
        ? 'Root Folder'
        : (group.name.get() ?? 'Folder');

    return InkWell(
      onTap: _pickDestination,
      borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Destination',
          prefixIcon: const Icon(KeyNestSymbols.folder, size: 20),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(left: 8, right: 16),
            child: Text(
              'Change',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          suffixIconConstraints: const BoxConstraints(),
        ),
        child: Text(
          '$vaultName • $folderName',
          style: theme.textTheme.bodyLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
