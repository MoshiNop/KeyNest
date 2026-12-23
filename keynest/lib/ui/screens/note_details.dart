import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart'; // ignore: implementation_imports
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/screens/group_list.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_custom_fields_editor.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_item_detail.dart';
import 'package:keynest/ui/widgets/keynest_password_history_sheet.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';

final _logger = Logger('note_details');

class NoteDetailsScreen extends StatefulWidget {
  const NoteDetailsScreen({
    super.key,
    this.entry,
    this.isEditing = false,
    this.initialFile,
    this.initialGroup,
    this.onSaved,
  });

  static Route<void> route({
    KdbxEntry? entry,
    bool isEditing = false,
    KdbxFile? initialFile,
    KdbxGroup? initialGroup,
    ValueChanged<KdbxEntry>? onSaved,
  }) => KeyNestPageRoute(
    settings: const RouteSettings(name: '/noteDetails'),
    builder: (context) => NoteDetailsScreen(
      key: entry != null ? ValueKey(entry.uuid) : null,
      entry: entry,
      isEditing: isEditing,
      initialFile: initialFile,
      initialGroup: initialGroup,
      onSaved: onSaved,
    ),
  );

  final KdbxEntry? entry;
  final bool isEditing;
  final KdbxFile? initialFile;
  final KdbxGroup? initialGroup;
  final ValueChanged<KdbxEntry>? onSaved;

  @override
  State<NoteDetailsScreen> createState() => _NoteDetailsScreenState();
}

class _NoteDetailsScreenState extends State<NoteDetailsScreen>
    implements KeyNestDetailPaneGuard {
  late bool _isEditing;
  bool _isDirty = false;
  bool _showNotes = false;
  final Set<String> _revealedCustomFields = <String>{};

  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  final List<CustomFieldModel> _customFields = [];

  KdbxFile? _selectedFile;
  KdbxGroup? _selectedGroup;
  KdbxEntry? _currentEntry;

  static bool _isInternalMetadataKey(String key) =>
      _internalMetadataKeys.contains(key);

  static const _internalMetadataKeys = {
    'Title',
    'Notes',
    'UserName',
    'Password',
    'URL',
    'RecordType',
    'ItemCategory',
    'KeyNest_Category',
    'ItemType',
    'KeyNest_ItemType',
    'KeyNest.ItemType',
    'IsDeleted',
    'CardColorHex',
    'CardFinish',
    'CardNetwork',
    'Cardholder',
    'OTPAuth',
    'is_favorite',
    'IsFavorite',
  };

  /// Attachments to remove when the note is saved. Discarding keeps them.
  final Set<KdbxKey> _removedAttachments = {};

  @override
  void initState() {
    super.initState();
    _currentEntry = widget.entry;
    _isEditing = widget.isEditing || widget.entry == null;

    _titleController = TextEditingController();
    _bodyController = TextEditingController();

    _titleController.addListener(_onTextChanged);
    _bodyController.addListener(_onTextChanged);

    _populateFromEntry();
  }

  void _onTextChanged() {
    if (!_isDirty && _isEditing) {
      setState(() => _isDirty = true);
    }
  }

  bool _isBodyProtected = false;
  final Set<String> _protectedCustomFieldKeys = <String>{};

  void _populateFromEntry() {
    final entry = _currentEntry;
    _removedAttachments.clear();
    _selectedFile = entry?.file ?? widget.initialFile;
    _selectedGroup = entry?.parent ?? widget.initialGroup;

    if (entry != null) {
      _titleController.text = entry.label ?? '';
      final notesStringVal = entry.getString(KdbxKey('Notes'));
      _isBodyProtected = notesStringVal is ProtectedValue;
      _bodyController.text = notesStringVal?.getText() ?? '';

      _customFields.clear();
      _protectedCustomFieldKeys.clear();
      for (final s in entry.stringEntries) {
        final k = s.key.key;
        if (!_isInternalMetadataKey(k) && s.value != null) {
          final val = s.value!.getText() ?? '';
          final wasProtected = s.value is ProtectedValue;
          if (wasProtected) {
            _protectedCustomFieldKeys.add(k);
          }
          final kind = KeyNestCustomFieldSheet.resolveFieldKind(
            entry,
            k,
            value: val,
            isProtected: wasProtected,
          );
          _customFields.add(CustomFieldModel(key: k, value: val, kind: kind));
        }
      }
    } else {
      _isBodyProtected = false;
      _protectedCustomFieldKeys.clear();
      _titleController.clear();
      _bodyController.clear();
      _customFields.clear();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_selectedFile == null) {
      try {
        final kdbxBloc = Provider.of<KdbxBloc>(context, listen: false);
        _selectedFile =
            widget.initialFile ?? kdbxBloc.openedFilesKdbx.firstOrNull;
        _selectedGroup = widget.initialGroup ?? _selectedFile?.body.rootGroup;
      } catch (_) {
        _selectedFile = widget.initialFile;
        _selectedGroup = widget.initialGroup;
      }
    }
  }

  @override
  void dispose() {
    _titleController.removeListener(_onTextChanged);
    _bodyController.removeListener(_onTextChanged);
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _copyToClipboard(String label, String value) {
    if (value.isEmpty) {
      return;
    }
    HapticFeedback.lightImpact();
    final isSensitive =
        label == 'Secure Note' ||
        KeyNestItemTypeHelper.isSensitiveFieldKey(label);
    if (isSensitive) {
      SecurityService.copySensitive(context, value, label: label);
    } else {
      SecurityService.copyNonSensitive(context, value, label: label);
    }
  }

  @override
  bool get hasUnsavedChanges => _isEditing && _isDirty;

  @override
  Future<bool> confirmDiscardChanges() => _confirmDiscard();

  Future<bool> _confirmDiscard() async {
    if (!_isDirty) {
      return true;
    }
    final confirm = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: 'Discard Changes?',
        content: 'You have unsaved changes that will be lost. Discard them?',
        positiveButtonText: 'Discard',
        negativeButtonText: 'Keep Editing',
        destructive: true,
      ),
    );
    return confirm == true;
  }

  Future<void> _handleBack() async {
    if (_isEditing && _isDirty) {
      final discard = await _confirmDiscard();
      if (!discard || !mounted) {
        return;
      }
    }

    if (!mounted) {
      return;
    }

    if (widget.entry == null) {
      Navigator.of(context).pop();
    } else if (_isEditing) {
      setState(() {
        _isEditing = false;
        _isDirty = false;
        _populateFromEntry();
      });
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _saveNote() async {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('Note title is required.'),
            duration: Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    if (body.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('Note content is required.'),
            duration: Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    final kdbxBloc = context.read<KdbxBloc>();
    final isNew = _currentEntry == null;

    final entry =
        _currentEntry ??
        kdbxBloc.createEntry(
          file: _selectedFile,
          group: _selectedGroup,
        );

    // If existing entry, preserve complete historical snapshot
    KdbxEntry? historyClone;
    if (!isNew && entry.parent != null) {
      historyClone = entry.cloneInto(entry.parent!, toHistoryEntry: true);
      entry.history.add(historyClone);
    }

    // Move folder if updated. A KDBX move only works within one file: changing
    // the vault copies the finished note over once all fields are set.
    final target = _selectedGroup;
    final changesVault = target != null && target.file != entry.file;
    if (!isNew && target != null && !changesVault && entry.parent != target) {
      entry.file.move(entry, target);
    }

    entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
    KeyNestItemTypeHelper.setItemType(entry, KeyNestItemType.note);
    if (entry.getString(KdbxKey('ItemCategory')) == null) {
      entry.setString(KdbxKey('ItemCategory'), PlainValue('Note'));
    }
    entry.setString(
      KdbxKey('Notes'),
      _isBodyProtected
          ? ProtectedValue.fromString(_bodyController.text)
          : PlainValue(_bodyController.text),
    );

    // Sync custom fields: delete removed
    final currentCustomKeys = _customFields.map((f) => f.key).toSet();
    for (final s in entry.stringEntries.toList()) {
      final k = s.key.key;
      if (!_isInternalMetadataKey(k) && !currentCustomKeys.contains(k)) {
        entry.removeString(s.key);
        entry.customData['FieldType_$k'] = '';
      }
    }

    // Set updated custom fields
    for (final custom in _customFields) {
      final isSensitive =
          _protectedCustomFieldKeys.contains(custom.key) ||
          custom.kind == CustomFieldKind.hidden ||
          custom.kind == CustomFieldKind.pin ||
          custom.kind == CustomFieldKind.authenticator ||
          KeyNestItemTypeHelper.isSensitiveFieldKey(
            custom.key,
            kind: custom.kind,
          );
      entry.setString(
        KdbxKey(custom.key),
        isSensitive
            ? ProtectedValue.fromString(custom.value)
            : PlainValue(custom.value),
      );
      entry.customData['FieldType_${custom.key}'] = custom.kind.name;
    }

    _removedAttachments
      ..forEach(entry.removeBinary)
      ..clear();

    KeyNestItemTypeHelper.upgradeEntrySensitiveFields(entry);
    entry.times.lastModificationTime.set(DateTime.now().toUtc());

    try {
      final KdbxEntry savedEntry;
      if (changesVault) {
        savedEntry = await KeyNestItemTypeHelper.moveEntryToGroup(
          sourceEntry: entry,
          targetGroup: target,
          kdbxBloc: kdbxBloc,
        );
      } else {
        await kdbxBloc.saveFile(entry.file);
        savedEntry = entry;
      }

      if (mounted) {
        _currentEntry = savedEntry;
        _isDirty = false;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            const SnackBar(
              content: Text('Note saved to encrypted vault'),
              duration: Duration(milliseconds: 1800),
            ),
          );

        if (widget.entry == null) {
          if (widget.onSaved != null) {
            widget.onSaved!(savedEntry);
          } else {
            // If this was a newly created note from FAB, pop back or show details
            Navigator.of(context).pop();
          }
        } else {
          setState(() {
            _isEditing = false;
            _populateFromEntry();
          });
        }
      }
    } catch (e, stack) {
      if (historyClone != null) {
        entry.history.remove(historyClone);
      }
      _logger.severe('Failed to save note to encrypted vault', e, stack);
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text('Error saving note: $e'),
            ),
          );
      }
    }
  }

  Future<void> _attachFile() async {
    final entry = _currentEntry;
    if (entry == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please save the note before adding attachments.'),
        ),
      );
      return;
    }

    try {
      if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
        await FilePickerWritable().openFile((fileInfo, file) async {
          final fileName = fileInfo.fileName ?? p.basename(file.path);
          final bytes = await file.readAsBytes();
          await _attachFileContent(entry, fileName, bytes);
          return fileInfo;
        });
      } else {
        final file = await openFile(acceptedTypeGroups: const []);
        if (file != null) {
          final fileName = p.basename(file.path);
          final bytes = await file.readAsBytes();
          await _attachFileContent(entry, fileName, bytes);
        }
      }
    } catch (e, stack) {
      _logger.warning('Failed to pick attachment', e, stack);
    }
  }

  Future<void> _attachFileContent(
    KdbxEntry entry,
    String fileName,
    Uint8List bytes,
  ) async {
    final kdbxBloc = context.read<KdbxBloc>();
    final attachmentProvider = await kdbxBloc.attachmentProviderForFileSource(
      entry.file,
    );

    await attachmentProvider.attachFile(
      entry: entry,
      fileName: fileName,
      bytes: bytes,
    );
    await kdbxBloc.saveFile(entry.file);
    if (mounted) {
      setState(() {});
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text('Attached "$fileName"'),
            duration: const Duration(milliseconds: 1800),
          ),
        );
    }
  }

  Future<KdbxGroup?> _showMoveToGroup(KdbxEntry entry) async {
    final kdbxBloc = context.read<KdbxBloc>();
    final newGroup = (await Navigator.of(context).push(
      GroupListFlat.route(
        {if (entry.parent != null) entry.parent!},
        groupListMode: GroupListMode.singleSelect,
      ),
    ))?.firstOrNull;
    if (newGroup != null && newGroup != entry.parent) {
      if (!mounted) {
        return null;
      }
      final isCrossVault = newGroup.file != entry.file;
      final moved = await KeyNestItemTypeHelper.promptAndMoveOrCopyEntry(
        context: context,
        entry: entry,
        targetGroup: newGroup,
        kdbxBloc: kdbxBloc,
      );
      if (mounted) {
        if (moved && isCrossVault) {
          Navigator.of(context).pop();
        } else {
          setState(() {
            _selectedGroup = newGroup;
          });
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text('Placed in "${newGroup.name.get() ?? 'Folder'}"'),
                duration: const Duration(milliseconds: 2000),
              ),
            );
        }
      }
    }
    return newGroup;
  }

  Future<void> _showDuplicateToGroup(KdbxEntry entry) async {
    final kdbxBloc = context.read<KdbxBloc>();
    final targetGroup = (await Navigator.of(context).push(
      GroupListFlat.route(
        {if (entry.parent != null) entry.parent!},
        groupListMode: GroupListMode.singleSelect,
      ),
    ))?.firstOrNull;
    if (targetGroup != null && mounted) {
      final cloned = await KeyNestItemTypeHelper.copyEntryToGroup(
        sourceEntry: entry,
        targetGroup: targetGroup,
        kdbxBloc: kdbxBloc,
      );
      if (mounted) {
        final targetVaultName = KeyNestVaultScope.cleanVaultName(
          kdbxBloc,
          targetGroup.file,
        );
        final targetFolderName = targetGroup.name.get() ?? 'Folder';
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                'Duplicated "${cloned.label ?? 'Note'}" into $targetVaultName » $targetFolderName',
              ),
              duration: const Duration(milliseconds: 2000),
            ),
          );
      }
    }
  }

  String _formatBytes(int bytes) {
    if (bytes <= 0) {
      return '0 B';
    }
    if (bytes < 1024) {
      return '$bytes B';
    }
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final entry = _currentEntry;

    return PopScope(
      canPop: !_isEditing || !_isDirty,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        await _handleBack();
      },
      child: Scaffold(
        backgroundColor: isDark
            ? KeyNestPalette.bgDark
            : KeyNestPalette.bgLight,
        appBar: _buildAppBar(context, isDark),
        body: _isEditing
            ? _buildEditModeBody(context, isDark, theme)
            : _buildViewModeBody(context, isDark, theme, entry!),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    final entry = _currentEntry;
    final isNew = entry == null;

    if (_isEditing) {
      return AppBar(
        title: Text(
          isNew ? 'New Note' : 'Edit Note',
        ),
        leading: IconButton(
          icon: const Icon(KeyNestSymbols.close),
          tooltip: 'Cancel',
          onPressed: _handleBack,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: KeyNestActionPillButton(
                tone: KeyNestActionPillTone.primary,
                icon: const Icon(KeyNestSymbols.check, size: 16),
                label: 'Save',
                onClick: _saveNote,
              ),
            ),
          ),
        ],
      );
    }

    return keyNestDetailAppBar(
      context: context,
      entry: entry!,
      onBack: _handleBack,
      onMove: () => _showMoveToGroup(entry),
      actions: [
        KeyNestFavoriteAction(
          entry: entry,
          onChanged: () {
            if (mounted) {
              setState(() {});
            }
          },
        ),
        // View -> Edit toggle
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Center(
            child: KeyNestActionPillButton(
              icon: const Icon(KeyNestSymbols.edit, size: 16),
              label: 'Edit',
              onClick: () {
                setState(() {
                  _isEditing = true;
                  _isDirty = false;
                  _populateFromEntry();
                });
              },
            ),
          ),
        ),
        KeyNestPopupMenuButton<String>(
          icon: const Icon(KeyNestSymbols.moreVert),
          onSelected: (val) async {
            if (val == 'move') {
              await _showMoveToGroup(entry);
            } else if (val == 'duplicate') {
              await _showDuplicateToGroup(entry);
            } else if (val == 'delete') {
              final kdbxBloc = context.read<KdbxBloc>();
              final navigator = Navigator.of(context);
              final scaffoldMessenger = ScaffoldMessenger.of(context);
              final isTrash = KeyNestItemTypeHelper.isEntryInTrash(entry);
              final confirm = await DialogUtils.showConfirmDialog(
                context: context,
                params: ConfirmDialogParams(
                  title: isTrash ? 'Delete Permanently' : 'Delete Note',
                  content: isTrash
                      ? 'Are you sure you want to permanently delete this note? This action cannot be undone.'
                      : 'Are you sure you want to delete this note?',
                  positiveButtonText: isTrash ? 'Delete Permanently' : 'Delete',
                  destructive: true,
                ),
              );
              if (confirm == true && mounted) {
                if (isTrash) {
                  entry.file.deletePermanently(entry);
                } else {
                  entry.file.deleteEntry(entry);
                }
                KeyNestItemTypeHelper.invalidateCache(entry);
                await kdbxBloc.saveFile(entry.file);
                KeyNestVaultScope.instance.notifyScopeChanged();
                if (mounted) {
                  navigator.pop();
                  scaffoldMessenger.clearSnackBars();
                  scaffoldMessenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        isTrash
                            ? 'Note permanently deleted'
                            : 'Note deleted successfully',
                      ),
                      duration: const Duration(milliseconds: 1800),
                    ),
                  );
                }
              }
            } else if (val == 'history') {
              await KeyNestPasswordHistorySheet.show(context, entry);
              if (mounted) {
                setState(() {});
              }
            }
          },
          itemBuilder: (ctx) => [
            const PopupMenuItem(
              value: 'move',
              child: Row(
                children: [
                  Icon(KeyNestSymbols.driveFileMove, size: 20),
                  SizedBox(width: 12),
                  Text('Move to Folder'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'duplicate',
              child: Row(
                children: [
                  Icon(KeyNestSymbols.contentCopy, size: 20),
                  SizedBox(width: 12),
                  Text('Duplicate'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(
                    KeyNestSymbols.delete,
                    color: Theme.of(context).colorScheme.error,
                    size: 20,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Delete',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'history',
              child: Row(
                children: [
                  const Icon(KeyNestSymbols.history, size: 20),
                  const SizedBox(width: 12),
                  Text(
                    entry.history.isNotEmpty
                        ? 'History (${entry.history.length})'
                        : 'History',
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildViewModeBody(
    BuildContext context,
    bool isDark,
    ThemeData theme,
    KdbxEntry entry,
  ) {
    final title = entry.label?.isNotEmpty == true
        ? entry.label!
        : 'Untitled Note';
    final isNotesProtected =
        entry.getString(KdbxKey('Notes')) is ProtectedValue;
    final isNotesMasked = isNotesProtected && !_showNotes;
    final body = entry.getString(KdbxKey('Notes'))?.getText() ?? '';
    final tags = keyNestTagsOf(entry);

    final customFields = entry.stringEntries
        .where(
          (e) =>
              !_isInternalMetadataKey(e.key.key) &&
              e.value?.getText()?.isNotEmpty == true,
        )
        .toList();

    final binaryEntries = entry.binaryEntries.toList();

    return KeyNestDetailBody(
      children: [
        KeyNestDetailHeader(entry: entry, title: title, kind: 'Secure note'),
        KeyNestFieldGroup(
          children: [
            KeyNestFieldRow(
              onTap: body.isNotEmpty && !isNotesMasked
                  ? () => _copyToClipboard('Note content', body)
                  : null,
              actions: [
                if (isNotesProtected)
                  KeyNestRowAction(
                    icon: isNotesMasked
                        ? KeyNestSymbols.visibility
                        : KeyNestSymbols.visibilityOff,
                    tooltip: isNotesMasked ? 'Reveal note' : 'Hide note',
                    onPressed: () => setState(() => _showNotes = !_showNotes),
                  ),
              ],
              isTall: true,
              value: Container(
                constraints: const BoxConstraints(minHeight: 120),
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: SelectableText(
                  isNotesMasked
                      ? '•' * 24
                      : (body.isNotEmpty ? body : 'This note is empty.'),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                    letterSpacing: isNotesMasked ? 2.5 : null,
                    color: body.isEmpty
                        ? KeyNestTokens.textSecondaryFor(isDark)
                        : null,
                  ),
                ),
              ),
            ),
          ],
        ),
        if (tags.isNotEmpty)
          KeyNestFieldGroup(children: [KeyNestTagsRow(tags: tags)]),
        KeyNestCustomFieldsGroup(
          entry: entry,
          title: 'More details',
          fields: customFields,
          isRevealed: _revealedCustomFields.contains,
          onToggle: (key) => setState(() {
            if (!_revealedCustomFields.remove(key)) {
              _revealedCustomFields.add(key);
            }
          }),
        ),
        KeyNestFieldGroup(
          title: 'Attachments',
          children: [
            for (final attachment in binaryEntries)
              KeyNestAttachmentRow(
                name: attachment.key.key,
                size: _formatBytes(attachment.value.value.length),
                onTap: () async {
                  await showModalBottomSheet<void>(
                    context: context,
                    builder: (ctx) => AttachmentBottomSheet(
                      entry: entry,
                      attachment: attachment,
                    ),
                  );
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
            KeyNestAddRow(
              icon: KeyNestSymbols.attachFile,
              label: 'Attach file',
              onPressed: _attachFile,
            ),
          ],
        ),
        KeyNestDetailFooter(entry: entry),
      ],
    );
  }

  Widget _buildEditModeBody(
    BuildContext context,
    bool isDark,
    ThemeData theme,
  ) {
    final entry = _currentEntry;
    final binaryEntries = [
      if (entry != null)
        for (final attachment in entry.binaryEntries)
          if (!_removedAttachments.contains(attachment.key)) attachment,
    ];

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth:
              KeyNestTokens.contentMaxWidth +
              (KeyNestPlatform.isDesktopOrWeb ? 56 : 32),
        ),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
            16,
            KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
            40,
          ),
          children: [
            KeyNestFieldGroup(
              children: [
                KeyNestFieldRow(
                  label: 'Title',
                  icon: KeyNestSymbols.title,
                  value: TextFormField(
                    controller: _titleController,
                    style: theme.textTheme.bodyLarge,
                    decoration: keyNestInlineInput('Recovery codes, door code'),
                  ),
                ),
                KeyNestFieldRow(
                  label: 'Note',
                  icon: KeyNestSymbols.notes,
                  isTall: true,
                  value: TextFormField(
                    controller: _bodyController,
                    minLines: 10,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                    decoration: keyNestInlineInput('Write your note'),
                  ),
                ),
              ],
            ),
            if (_selectedFile != null)
              KeyNestDestinationTile(
                file: _selectedFile!,
                group: _selectedGroup,
                onChangeDestination: () async {
                  final dest = await KeyNestDestinationPickerSheet.show(
                    context,
                    initialFile: _selectedFile,
                    initialGroup: _selectedGroup,
                  );
                  if (dest != null && mounted) {
                    setState(() {
                      _selectedFile = dest.file;
                      _selectedGroup = dest.group;
                      _isDirty = true;
                    });
                  }
                },
              ),
            KeyNestCustomFieldsEditor(
              fields: _customFields,
              reservedKeys: _internalMetadataKeys,
              onChange: (mutation) => setState(() {
                mutation();
                _isDirty = true;
              }),
            ),
            KeyNestFieldGroup(
              title: 'Attachments',
              children: [
                for (final attachment in binaryEntries)
                  KeyNestFieldRow(
                    icon: KeyNestSymbols.description,
                    value: Text(
                      attachment.key.key,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    actions: [
                      Text(
                        _formatBytes(attachment.value.value.length),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                      const SizedBox(width: 4),
                      KeyNestRowAction(
                        icon: KeyNestSymbols.delete,
                        tooltip: 'Remove attachment',
                        onPressed: () async {
                          final confirm = await DialogUtils.showConfirmDialog(
                            context: context,
                            params: ConfirmDialogParams(
                              title: 'Remove Attachment',
                              content:
                                  'Remove "${attachment.key.key}" from note?',
                              positiveButtonText: 'Remove',
                              destructive: true,
                            ),
                          );
                          if (confirm == true && mounted) {
                            setState(() {
                              _removedAttachments.add(attachment.key);
                              _isDirty = true;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                if (entry != null)
                  KeyNestAddRow(
                    icon: KeyNestSymbols.attachFile,
                    label: 'Add File',
                    onPressed: _attachFile,
                  )
                else
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const KeyNestFieldGlyph(KeyNestSymbols.attachFile),
                        Expanded(
                          child: Text(
                            'Save the note first to attach files.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: KeyNestTokens.textSecondaryFor(isDark),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
