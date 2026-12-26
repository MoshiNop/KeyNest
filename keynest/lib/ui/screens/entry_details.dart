// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:io' as io;

import 'package:clock/clock.dart';
import 'package:collection/collection.dart' show IterableExtension;
import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_async_utils/flutter_async_utils.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart'; // ignore: implementation_imports
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/storage_exception.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/barcodescan_screen.dart';
import 'package:keynest/ui/screens/entry_totp.dart';
import 'package:keynest/ui/screens/group_list.dart';
import 'package:keynest/ui/screens/hud.dart';
import 'package:keynest/ui/screens/password_generator.dart';
import 'package:keynest/ui/screens/password_list.dart';
import 'package:keynest/ui/widgets/icon_selector.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/ui/widgets/keynest_add_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_category_picker.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_duplicate_warning_sheet.dart';
import 'package:keynest/ui/widgets/keynest_item_detail.dart';
import 'package:keynest/ui/widgets/keynest_password_history_sheet.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/ui/widgets/keynest_totp_tile.dart';
import 'package:keynest/ui/widgets/shortcut/keynest_intents.dart';
import 'package:keynest/ui/widgets/shortcut/shortcuts.dart';
import 'package:keynest/utils/base32utils.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/duplicate_detector.dart';
import 'package:keynest/utils/entry_totp_helper.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/kdbx_history.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/otpauth.dart';
import 'package:keynest/utils/password_generator.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/stored_names.dart';
import 'package:keynest/utils/totp_parser.dart';
import 'package:logging/logging.dart';
import 'package:mime/mime.dart';
import 'package:open_file/open_file.dart';
import 'package:otp/otp.dart';
import 'package:otpauth_migration/otpauth_migration.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tuple/tuple.dart';

final _logger = Logger('entry_details');

class EntryDetailsScreen extends StatefulWidget {
  const EntryDetailsScreen({
    super.key,
    required this.entry,
    this.isNew = false,
    this.isEditing = false,
  });

  static Route<bool> route({
    required KdbxEntry entry,
    bool isNew = false,
    bool isEditing = false,
  }) => KeyNestPageRoute<bool>(
    settings: const RouteSettings(name: '/entry'),
    builder: (context) => EntryDetailsScreen(
      key: ValueKey(entry.uuid),
      entry: entry,
      isNew: isNew,
      isEditing: isEditing,
    ),
  );

  final KdbxEntry entry;
  final bool isNew;
  final bool isEditing;

  @override
  _EntryDetailsScreenState createState() => _EntryDetailsScreenState();
}

class _EntrySnapshot {
  _EntrySnapshot({
    required this.strings,
    required this.binaries,
    required this.icon,
    required this.customIcon,
    required this.tags,
    required this.customData,
    required this.lastModificationTime,
    this.parent,
  });

  factory _EntrySnapshot.capture(KdbxEntry entry) {
    final strings = <KdbxKey, StringValue>{};
    for (final s in entry.stringEntries) {
      if (s.value != null) {
        strings[s.key] = s.value!;
      }
    }
    final binaries = <KdbxKey, KdbxBinary>{};
    for (final b in entry.binaryEntries) {
      binaries[b.key] = b.value;
    }
    final customData = <String, String>{};
    for (final cd in entry.customData.entries) {
      customData[cd.key] = cd.value;
    }
    return _EntrySnapshot(
      strings: strings,
      binaries: binaries,
      icon: entry.icon.get(),
      customIcon: entry.customIcon,
      tags: entry.tags.get(),
      customData: customData,
      lastModificationTime: entry.times.lastModificationTime.get(),
      parent: entry.parent,
    );
  }

  final Map<KdbxKey, StringValue> strings;
  final Map<KdbxKey, KdbxBinary> binaries;
  final KdbxIcon? icon;
  final KdbxCustomIcon? customIcon;
  final String? tags;
  final Map<String, String> customData;
  final DateTime? lastModificationTime;
  final KdbxGroup? parent;

  bool hasChangesFrom(KdbxEntry entry) {
    final currentStrings = <KdbxKey, StringValue>{};
    for (final s in entry.stringEntries) {
      if (s.value != null) {
        currentStrings[s.key] = s.value!;
      }
    }
    if (currentStrings.length != strings.length) {
      return true;
    }
    for (final e in strings.entries) {
      final cur = currentStrings[e.key];
      if (cur == null) {
        return true;
      }
      if ((cur.getText() ?? '') != (e.value.getText() ?? '') ||
          (cur is ProtectedValue) != (e.value is ProtectedValue)) {
        return true;
      }
    }

    final currentBinaries = <KdbxKey, KdbxBinary>{
      for (final b in entry.binaryEntries) b.key: b.value,
    };
    if (currentBinaries.length != binaries.length) {
      return true;
    }
    for (final b in binaries.entries) {
      final curBin = currentBinaries[b.key];
      if (curBin == null ||
          curBin.isProtected != b.value.isProtected ||
          !listEquals(curBin.value, b.value.value)) {
        return true;
      }
    }

    if (entry.icon.get() != icon ||
        entry.customIcon?.uuid != customIcon?.uuid ||
        (entry.tags.get() ?? '') != (tags ?? '')) {
      return true;
    }

    final currentCustomData = <String, String>{
      for (final cd in entry.customData.entries) cd.key: cd.value,
    };
    if (currentCustomData.length != customData.length) {
      return true;
    }
    for (final cd in customData.entries) {
      if (currentCustomData[cd.key] != cd.value) {
        return true;
      }
    }
    return false;
  }

  KdbxEntry toHistoryEntry(KdbxEntry entry) {
    final hist = entry.cloneInto(
      entry.parent ?? entry.file.body.rootGroup,
      toHistoryEntry: true,
    );
    restore(hist);
    return hist;
  }

  /// Moves [entry] back to the folder it was in. A new vault is a new entry.
  void restoreFolder(KdbxEntry entry) {
    final original = parent;
    if (original != null &&
        entry.parent != null &&
        entry.parent != original &&
        original.file == entry.file) {
      entry.file.move(entry, original);
    }
  }

  void restore(KdbxEntry entry) {
    final currentKeys = entry.stringEntries.map((e) => e.key).toList();
    for (final k in currentKeys) {
      if (!strings.containsKey(k)) {
        entry.removeString(k);
      }
    }
    for (final e in strings.entries) {
      entry.setString(e.key, e.value);
    }

    final currentBinKeys = entry.binaryEntries.map((e) => e.key).toList();
    currentBinKeys.forEach(entry.removeBinary);
    for (final b in binaries.entries) {
      entry.file.ctx.addBinary(b.value);
      entry.createBinary(
        isProtected: b.value.isProtected,
        name: b.key.key,
        bytes: b.value.value,
      );
    }

    if (icon != null) {
      entry.icon.set(icon!);
    }
    entry.customIcon = customIcon;
    if (tags != null) {
      entry.tags.set(tags!);
    } else {
      entry.tags.remove();
    }

    final restoredCustomData = KdbxCustomData.create();
    for (final e in customData.entries) {
      restoredCustomData[e.key] = e.value;
    }
    entry.customData.overwriteFrom(restoredCustomData);

    if (lastModificationTime != null) {
      entry.times.lastModificationTime.set(lastModificationTime!);
    }
  }
}

class _EntryDetailsScreenState extends State<EntryDetailsScreen>
    with
        TaskStateMixin<EntryDetailsScreen>,
        StreamSubscriberMixin<EntryDetailsScreen>,
        KdbxObjectSavableStateMixin<EntryDetailsScreen>
    implements KeyNestDetailPaneGuard {
  bool _isSaved = false;
  late bool _isNew;
  late bool _isEditing;
  int _viewVersion = 0;
  _EntrySnapshot? _entrySnapshot;

  @override
  bool get hasUnsavedChanges =>
      _isEditing &&
      (isFormDirty || (_entrySnapshot?.hasChangesFrom(widget.entry) ?? false));

  @override
  Future<bool> confirmDiscardChanges() async {
    if (!hasUnsavedChanges || !mounted) {
      return true;
    }
    final loc = AppLocalizations.of(context);
    final discard = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: loc.unsavedChangesWarningTitle,
        content: loc.unsavedChangesWarningBody,
        positiveButtonText: loc.unsavedChangesDiscardActionLabel,
        destructive: true,
      ),
    );
    return discard;
  }

  @override
  void initState() {
    super.initState();
    _isNew = widget.isNew;
    _isEditing = widget.isNew || widget.isEditing;
    if (_isEditing && !_isNew) {
      _entrySnapshot = _EntrySnapshot.capture(widget.entry);
    }
  }

  /// Undoes everything done to the entry since editing started.
  void _revertEdits() {
    final snapshot = _entrySnapshot;
    if (snapshot == null) {
      return;
    }
    snapshot
      ..restore(widget.entry)
      ..restoreFolder(widget.entry);
    _entrySnapshot = null;
  }

  void _cancelEditing() {
    final kdbxBloc = context.read<KdbxBloc>();
    setState(() {
      _revertEdits();
      _isEditing = false;
      isFormDirty = false;
      entryViewModel = EntryViewModel(widget.entry, kdbxBloc);
    });
  }

  KdbxEntry? _recordRevisionHistoryIfEdited() {
    if (_isNew || _entrySnapshot == null) {
      return null;
    }
    if (!_entrySnapshot!.hasChangesFrom(widget.entry)) {
      return null;
    }
    return addRevision(
      widget.entry,
      _entrySnapshot!.toHistoryEntry(widget.entry),
    );
  }

  @override
  Future<void> onFileSaved() async {
    if (mounted) {
      _isSaved = true;
      _isNew = false;
      _entrySnapshot = null;
      widget.entry.times.lastModificationTime.set(clock.now().toUtc());
      EntryTotpHelper.invalidateCache(widget.entry);
      KeyNestItemTypeHelper.invalidateCache(widget.entry);
      final kdbxBloc = context.read<KdbxBloc>();
      setState(() {
        _viewVersion++;
        _isEditing = false;
        isFormDirty = false;
        entryViewModel = EntryViewModel(widget.entry, kdbxBloc);
      });
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(context.loc.entryDetailsChangesSaved),
            duration: const Duration(milliseconds: 1500),
          ),
        );
    }
  }

  bool _isDiscarded = false;

  void _cleanupUnsavedEntry() {
    if (_isDiscarded || _isSaved || !_isNew) {
      return;
    }
    _isDiscarded = true;
    try {
      if (widget.entry.parent != null) {
        widget.entry.file.deletePermanently(widget.entry);
      }
    } catch (e, stack) {
      _logger.warning('Error discarding unsaved new entry', e, stack);
    }
  }

  @override
  void dispose() {
    if (_isEditing && !_isNew) {
      _revertEdits();
    }
    _cleanupUnsavedEntry();
    super.dispose();
  }

  @override
  KdbxFile get file => widget.entry.file;

  @override
  Changeable<KdbxNode> get kdbxObject => widget.entry;
  @override
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final entryDetailsKey = GlobalKey<_EntryDetailsState>();
  EntryViewModel? entryViewModel;

  Future<KdbxGroup?> _showMoveToGroup(KdbxEntry entry) async {
    final loc = context.loc;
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
            entryViewModel = EntryViewModel(entry, kdbxBloc);
          });
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  loc.itemDetailPlacedIn(
                    newGroup.name.get() ?? loc.commonFolder,
                  ),
                ),
                duration: const Duration(milliseconds: 2000),
              ),
            );
        }
      }
    }
    return newGroup;
  }

  Future<void> _showDuplicateToGroup(KdbxEntry entry) async {
    final loc = context.loc;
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
        final targetFolderName = targetGroup.name.get() ?? loc.commonFolder;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                loc.itemDetailDuplicatedInto(
                  cloned.label ?? loc.entryDetailsFallbackName,
                  targetVaultName,
                  targetFolderName,
                ),
              ),
              duration: const Duration(milliseconds: 2000),
            ),
          );
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final kdbxBloc = context.watch<KdbxBloc>();
    if (entryViewModel == null) {
      entryViewModel = EntryViewModel(widget.entry, kdbxBloc);
      handleSubscription(
        widget.entry.file.dirtyObjectsChanged.listen((event) {
          setState(() {
            entryViewModel = EntryViewModel(widget.entry, kdbxBloc);
          });
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = entryViewModel!;
    final entry = widget.entry;
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: keyNestDetailAppBar(
        context: context,
        entry: entry,
        onBack: () {
          if (_isEditing || (_isNew && !_isSaved)) {
            Navigator.of(context).maybePop();
          } else {
            Navigator.of(context).pop(_isSaved);
          }
        },
        onMove: () => _showMoveToGroup(entry),
        actions: <Widget>[
          if (!_isEditing) ...[
            KeyNestFavoriteAction(
              entry: entry,
              onChanged: () {
                if (mounted) {
                  setState(() {
                    entryViewModel = EntryViewModel(
                      entry,
                      context.read<KdbxBloc>(),
                    );
                  });
                }
              },
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: KeyNestActionPillButton(
                  icon: const Icon(KeyNestSymbols.edit, size: 16),
                  label: loc.editAction,
                  onClick: () {
                    setState(() {
                      _entrySnapshot = _EntrySnapshot.capture(widget.entry);
                      _isEditing = true;
                    });
                  },
                ),
              ),
            ),
          ] else ...[
            if (!_isNew)
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Center(
                  child: KeyNestActionPillButton(
                    icon: const Icon(KeyNestSymbols.close, size: 16),
                    label: loc.cancel,
                    onClick: () async {
                      if (await confirmDiscardChanges() && mounted) {
                        _cancelEditing();
                      }
                    },
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Center(
                  child: KeyNestActionPillButton(
                    icon: const Icon(KeyNestSymbols.close, size: 16),
                    label: loc.cancel,
                    onClick: () async {
                      final navigator = Navigator.of(context);
                      if (await confirmDiscardChanges() && mounted) {
                        _cleanupUnsavedEntry();
                        navigator.pop(false);
                      }
                    },
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: KeyNestActionPillButton(
                  tone: KeyNestActionPillTone.primary,
                  icon: const Icon(KeyNestSymbols.check, size: 16),
                  label: loc.saveButtonLabel,
                  enabled: saveCallback != null,
                  onClick: () => saveCallback?.call(),
                ),
              ),
            ),
          ],
          KeyNestPopupMenuButton<String>(
            key: const ValueKey('appBarOverflowMenu'),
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
                    title: isTrash
                        ? loc.deletePermanentlyAction
                        : loc.entryDetailsDeleteTitle,
                    content: isTrash
                        ? loc.entryDetailsDeletePermanentlyConfirm
                        : loc.entryDetailsDeleteConfirm,
                    positiveButtonText: isTrash
                        ? loc.deletePermanentlyAction
                        : loc.deleteAction,
                    destructive: true,
                  ),
                );
                if (confirm == true && mounted) {
                  subscriptions.cancelSubscriptions();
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
                              ? loc.entryDetailsDeletedPermanently
                              : loc.deletedEntry,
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
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'move',
                child: Row(
                  children: [
                    const Icon(KeyNestSymbols.driveFileMove, size: 20),
                    const SizedBox(width: 12),
                    Text(loc.itemDetailMoveToFolder),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'duplicate',
                child: Row(
                  children: [
                    const Icon(KeyNestSymbols.contentCopy, size: 20),
                    const SizedBox(width: 12),
                    Text(loc.itemDetailDuplicate),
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
                      loc.deleteAction,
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
                          ? loc.itemDetailHistoryCount(entry.history.length)
                          : loc.itemDetailHistory,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) {
            return;
          }
          final navigator = Navigator.of(context);
          if (!await confirmDiscardChanges() || !mounted) {
            return;
          }
          if (_isNew && !_isSaved) {
            _cleanupUnsavedEntry();
            navigator.pop(false);
          } else if (_isEditing) {
            _cancelEditing();
          } else {
            navigator.pop(_isSaved);
          }
        },
        child: _isEditing
            ? Form(
                key: formKey,
                onChanged: () {
                  if (!isFormDirty) {
                    setState(() => isFormDirty = true);
                  }
                },
                child: EntryDetails(
                  key: entryDetailsKey,
                  entry: vm,
                  isNew: _isNew,
                  onSavedPressed: !isDirty && !entry.isDirty
                      ? null
                      : saveCallback,
                ),
              )
            : _EntryViewMode(
                key: ValueKey(
                  '${widget.entry.uuid}-$_viewVersion-${widget.entry.times.lastModificationTime.get()?.millisecondsSinceEpoch ?? 0}',
                ),
                entry: widget.entry,
                commonFields: Provider.of<CommonFields>(context),
              ),
      ),
    );
  }
}

mixin KdbxObjectSavableStateMixin<T extends StatefulWidget>
    on State<T>, TaskStateMixin<T>, StreamSubscriberMixin<T> {
  GlobalKey<FormState> get formKey;

  KdbxFile get file;

  bool _isObjectDirty = false;

  bool get isDirty => _isObjectDirty || isFormDirty;
  bool isFormDirty = false;

  Changeable<KdbxNode> get kdbxObject;

  @protected
  Future<void> onFileSaved() async {}

  @override
  void initState() {
    super.initState();
    _registerListener();
  }

  @override
  void didUpdateWidget(T oldWidget) {
    super.didUpdateWidget(oldWidget);
    _registerListener();
  }

  void _registerListener() {
    subscriptions.cancelSubscriptions();
    handleSubscription(
      kdbxObject.changes.listen((change) {
        _logger.finer(
          '_isObjectDirty = ${change.isDirty} (before: $_isObjectDirty / formDirty: $isFormDirty',
        );
        setState(() {
          _isObjectDirty = change.isDirty;
        });
      }),
    );
  }

  @protected
  VoidCallback? get saveCallback => asyncTaskCallback(() async {
    final loc = AppLocalizations.of(context);
    final form = formKey.currentState;
    if (form == null) {
      return;
    }
    if (form.validate()) {
      form.save();
      if (kdbxObject is KdbxEntry) {
        final entry = kdbxObject as KdbxEntry;
        final currentTitle = entry
            .getString(KdbxKeyCommon.TITLE)
            ?.getText()
            ?.trim();
        final recordType = entry.getString(KdbxKey('RecordType'))?.getText();
        if ((currentTitle == null || currentTitle.isEmpty) &&
            recordType != null &&
            recordType.isNotEmpty) {
          entry.setString(KdbxKeyCommon.TITLE, PlainValue(recordType));
        }

        final itemType = KeyNestItemTypeHelper.getItemType(entry);
        if (itemType == KeyNestItemType.login) {
          final title =
              entry.getString(KdbxKeyCommon.TITLE)?.getText()?.trim() ?? '';
          final username =
              entry.getString(KdbxKeyCommon.USER_NAME)?.getText()?.trim() ?? '';
          final email =
              entry.getString(KdbxKey('Email'))?.getText()?.trim() ?? '';

          if (title.isEmpty) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Text(loc.entryDetailsTitleRequiredMessage),
                  duration: const Duration(milliseconds: 2500),
                ),
              );
            return;
          }

          if (username.isEmpty && email.isEmpty) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Text(loc.entryDetailsUsernameOrEmailRequired),
                  duration: const Duration(milliseconds: 2500),
                ),
              );
            return;
          }
        }

        // Check for potential duplicate if this is a newly created entry
        if (widget is EntryDetailsScreen &&
            (widget as EntryDetailsScreen).isNew) {
          final dupes = KeyNestDuplicateDetector.findPotentialDuplicates(
            file: file,
            entry: entry,
          );
          if (dupes.isNotEmpty && mounted) {
            final resolution = await KeyNestDuplicateWarningSheet.show(
              context,
              match: dupes.first,
            );
            if (resolution == DuplicateResolutionAction.cancel ||
                resolution == null) {
              return;
            }
            if (resolution == DuplicateResolutionAction.openExisting) {
              final existing = dupes.first.existingEntry;
              entry.file.deletePermanently(entry);
              if (!mounted) {
                return;
              }
              Navigator.of(context).pushReplacement(
                EntryDetailsScreen.route(entry: existing),
              );
              return;
            }
          }
        }
      }
      setState(() => isFormDirty = false);
      final kdbxBloc = Provider.of<KdbxBloc>(context, listen: false);
      if (kdbxBloc.fileForKdbxFile(file).fileSource.supportsWrite) {
        KdbxEntry? recordedHistory;
        try {
          if (kdbxObject is KdbxEntry) {
            KeyNestItemTypeHelper.upgradeEntrySensitiveFields(
              kdbxObject as KdbxEntry,
            );
          }
          if (this is _EntryDetailsScreenState) {
            recordedHistory = (this as _EntryDetailsScreenState)
                ._recordRevisionHistoryIfEdited();
          }
          await kdbxBloc.saveFile(file);
          await onFileSaved();
        } on StorageException catch (e, stackTrace) {
          if (recordedHistory != null && kdbxObject is KdbxEntry) {
            (kdbxObject as KdbxEntry).history.remove(recordedHistory);
          }
          _logger.warning('Error while saving database.', e, stackTrace);
          await DialogUtils.showErrorDialog(
            context,
            loc.errorWhileSavingTitle,
            loc.errorWhileSavingBody(e),
          );
          return;
        } catch (e, stackTrace) {
          if (recordedHistory != null && kdbxObject is KdbxEntry) {
            (kdbxObject as KdbxEntry).history.remove(recordedHistory);
          }
          _logger.severe('Error while saving database.', e, stackTrace);
          if (mounted) {
            await DialogUtils.showErrorDialog(
              context,
              loc.errorWhileSavingTitle,
              loc.errorWhileSavingBody(e),
            );
          }
          rethrow;
        }
      } else {
        await DialogUtils.showSimpleAlertDialog(
          context,
          null,
          loc.databaseDoesNotSupportSaving,
          routeAppend: 'databaseNoSupportSaving',
        );
      }
    }
  });
}

enum FieldType {
  string,
  otp,
}

class EntryDetails extends StatefulWidget {
  const EntryDetails({
    super.key,
    required this.entry,
    required this.onSavedPressed,
    this.isNew = false,
  });

  final EntryViewModel entry;
  final VoidCallback? onSavedPressed;
  final bool isNew;

  @override
  _EntryDetailsState createState() => _EntryDetailsState();
}

class _EntryDetailsState extends State<EntryDetails>
    with StreamSubscriberMixin {
  final Set<KdbxKey> _deletedFieldKeys = <KdbxKey>{};
  List<Tuple3<GlobalKey<_EntryFieldState>, KdbxKey, CommonField?>>? _fieldKeys;

  IntentActionRegistration? _shortcutRegistration;

  @override
  void dispose() {
    _shortcutRegistration?.dispose();
    super.dispose();
  }

  void _initShortcutListener(
    KeyboardShortcutEvents events,
    CommonFields commonFields,
  ) {
    _shortcutRegistration?.dispose();
    _shortcutRegistration = events.registerActions({
      CopyPasswordIntent: CallbackAction(
        onInvoke: (_) {
          final context = FocusManager.instance.primaryFocus?.context;
          if (context != null) {
            _logger.fine('context: $context');
            EditableTextState? editableState;
            if (context is StatefulElement &&
                context.state is EditableTextState) {
              editableState = context.state as EditableTextState;
            }
            editableState ??= context
                .findAncestorStateOfType<EditableTextState>();
            if (editableState != null) {
              final ctrl = editableState.widget.controller;
              if (!ctrl.selection.isCollapsed && ctrl.selection.isNormalized) {
                final data = ctrl.selection.textInside(ctrl.text);
                if (data.isNotEmpty) {
                  final ancestorField = context
                      .findAncestorStateOfType<_EntryFieldState>();
                  if (ancestorField != null && ancestorField._isProtected) {
                    SecurityService.copySensitive(
                      context,
                      data,
                      label:
                          ancestorField.widget.commonField?.displayName ??
                          ancestorField.widget.fieldKey.key,
                    );
                  } else {
                    SecurityService.copyNonSensitive(
                      context,
                      data,
                      label: context.loc.entryDetailsSelection,
                    );
                  }
                  return null;
                }
              }
            }

            final entryFieldState = context
                .findAncestorStateOfType<_EntryFieldState>();
            if (entryFieldState != null) {
              entryFieldState.copyValue();
              return null;
            }
            if (editableState != null || isEditableTextFocused(context)) {
              return null;
            }
          }

          _copyField([commonFields.password]);
          return null;
        },
      ),
      CopyUsernameIntent: CallbackAction(
        onInvoke: (_) {
          _copyField([commonFields.userName]);
          return null;
        },
      ),
      CopyTotpIntent: CallbackAction(
        onInvoke: (_) {
          _logger.fine('Copying ${commonFields.otpAuth}');
          _copyField([
            commonFields.otpAuth,
            commonFields.otpAuthCompat2,
            commonFields.otpAuthCompat1,
          ]);
          return null;
        },
      ),
      OpenUrlIntent: CallbackAction(
        onInvoke: (_) {
          _fieldStateFor(commonFields.url)?.openUrl();
          return null;
        },
      ),
      CopyUrlIntent: CallbackAction(
        onInvoke: (_) {
          _fieldStateFor(commonFields.url)?.copyValue();
          return null;
        },
      ),
    });
  }

  _EntryFieldState? _fieldStateFor(CommonField commonField) => _fieldKeys!
      .firstWhereOrNull((f) => f.item2 == commonField.key)
      ?.item1
      .currentState;

  Future<bool> _copyField(List<CommonField> commonFields) async {
    for (final commonField in commonFields) {
      if (await _copyFieldValue(commonField)) {
        return true;
      }
    }
    if (!mounted) {
      return false;
    }
    final loc = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(loc.copiedFieldEmpty(commonFields.first.displayName)),
          duration: const Duration(milliseconds: 1800),
        ),
      );
    return false;
  }

  Future<bool> _copyFieldValue(CommonField commonField) async {
    final field = _fieldStateFor(commonField);
    if (field != null) {
      if (await field.copyValue()) {
        return true;
      }
    }
    if (!mounted) {
      return false;
    }
    final entry = widget.entry.entry;
    final value = entry.getString(commonField.key);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    if (value == null || value.getText() == null) {
      return false;
    }
    final text = value.getText() ?? CharConstants.empty;
    final commonFields = Provider.of<CommonFields>(context, listen: false);
    final isSensitive =
        commonField == commonFields.password ||
        commonField == commonFields.otpAuth ||
        KeyNestItemTypeHelper.isSensitiveFieldKey(commonField.key.key);
    if (isSensitive) {
      await SecurityService.copySensitive(
        context,
        text,
        label: commonField.displayName,
      );
    } else {
      await SecurityService.copyNonSensitive(
        context,
        text,
        label: commonField.displayName,
      );
    }
    return true;
  }

  static bool _isInternalMetadataKey(KdbxKey key) {
    const hidden = {
      'ItemType',
      'KeyNest_ItemType',
      'KeyNest.ItemType',
      'RecordType',
      'ItemCategory',
      'KeyNest_Category',
      'IsDeleted',
      'is_favorite',
      'IsFavorite',
      'CardColorHex',
      'CardFinish',
      'CardNetwork',
      'Cardholder',
      'OTPAuth',
    };
    return hidden.contains(key.key);
  }

  void _initFields(CommonFields commonFields) {
    final entry = widget.entry.entry;
    final itemType = KeyNestItemTypeHelper.getItemType(entry);
    final isRecord =
        entry.getString(KdbxKey('ItemCategory'))?.getText() == 'Record' ||
        entry.getString(KdbxKey('RecordType')) != null ||
        itemType == KeyNestItemType.record;
    final isTwoFactor = itemType == KeyNestItemType.twoFactor;

    final nonCommonKeys = entry.stringEntries.where(
      (str) =>
          !commonFields.isCommon(str.key) &&
          !_isInternalMetadataKey(str.key) &&
          !_deletedFieldKeys.contains(str.key),
    );
    final oldKeys = _fieldKeys == null
        ? <KdbxKey, GlobalKey<_EntryFieldState>>{}
        : Map.fromEntries(_fieldKeys!.map((e) => MapEntry(e.item2, e.item1)));

    if (isRecord) {
      final otherCommonFields = commonFields.fields.where(
        (f) =>
            f.key != commonFields.title.key &&
            !_deletedFieldKeys.contains(f.key) &&
            (entry.getString(f.key) != null ||
                (widget.isNew && f.key == commonFields.notes.key)),
      );

      final titleTuple =
          Tuple3<GlobalKey<_EntryFieldState>, KdbxKey, CommonField?>(
            oldKeys[commonFields.title.key] ??
                GlobalKey<_EntryFieldState>(
                  debugLabel: commonFields.title.key.toString(),
                ),
            commonFields.title.key,
            commonFields.title,
          );

      _fieldKeys = [
        titleTuple,
        ...nonCommonKeys.map(
          (f) => Tuple3<GlobalKey<_EntryFieldState>, KdbxKey, CommonField?>(
            oldKeys[f.key] ??
                GlobalKey<_EntryFieldState>(debugLabel: f.key.toString()),
            f.key,
            null,
          ),
        ),
        ...otherCommonFields.map(
          (f) => Tuple3(
            oldKeys[f.key] ??
                GlobalKey<_EntryFieldState>(debugLabel: f.key.toString()),
            f.key,
            f,
          ),
        ),
      ];
    } else if (isTwoFactor) {
      final relevantFields = commonFields.fields.where(
        (f) =>
            !_deletedFieldKeys.contains(f.key) &&
            (f.key == commonFields.title.key ||
                f.key == commonFields.userName.key ||
                f.key == commonFields.otpAuth.key ||
                entry.getString(f.key) != null ||
                (widget.isNew && f.key == commonFields.notes.key)),
      );
      _fieldKeys = [
        ...relevantFields.map(
          (f) => Tuple3<GlobalKey<_EntryFieldState>, KdbxKey, CommonField?>(
            oldKeys[f.key] ??
                GlobalKey<_EntryFieldState>(debugLabel: f.key.toString()),
            f.key,
            f,
          ),
        ),
        ...nonCommonKeys.map(
          (f) => Tuple3<GlobalKey<_EntryFieldState>, KdbxKey, CommonField?>(
            oldKeys[f.key] ??
                GlobalKey<_EntryFieldState>(debugLabel: f.key.toString()),
            f.key,
            null,
          ),
        ),
      ];
    } else {
      _fieldKeys = commonFields.fields
          .where(
            (f) =>
                !_deletedFieldKeys.contains(f.key) &&
                (f.showByDefault ||
                    entry.getString(f.key) != null ||
                    (widget.isNew && f.key == commonFields.notes.key)),
          )
          .map(
            (f) => Tuple3<GlobalKey<_EntryFieldState>, KdbxKey, CommonField?>(
              oldKeys[f.key] ??
                  GlobalKey<_EntryFieldState>(debugLabel: f.key.toString()),
              f.key,
              f,
            ),
          )
          .followedBy(
            nonCommonKeys.map(
              (f) => Tuple3(
                oldKeys[f.key] ??
                    GlobalKey<_EntryFieldState>(debugLabel: f.key.toString()),
                f.key,
                null,
              ),
            ),
          )
          .toList();
    }
    _logger.fine('Listing on changes for ${widget.entry.label}');
    handleSubscription(
      entry.changes.listen((event) {
        _logger.fine('Widget entry changed.');
        setState(() {});
      }),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _logger.info('_EntryDetailsState.didChangeDependencies');
    if (_fieldKeys == null) {
      subscriptions.cancelSubscriptions();
      _initFields(Provider.of<CommonFields>(context));
      _initShortcutListener(
        Provider.of<KeyboardShortcutEvents>(context),
        Provider.of<CommonFields>(context),
      );
    }
  }

  @override
  void didUpdateWidget(EntryDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    _logger.fine('_EntryDetailsState.didUpdateWidget');
    if (oldWidget.entry != widget.entry) {
      _logger.info('_EntryDetailsState: widget.entry changed.');
      _initFields(Provider.of<CommonFields>(context));
    }
  }

  @override
  Widget build(BuildContext context) {
    final commonFields = Provider.of<CommonFields>(context);
    final vm = widget.entry;
    final entry = widget.entry.entry;
    final loc = AppLocalizations.of(context);

    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            // As wide as the page that shows the item: there the limit does
            // not include the margins.
            maxWidth:
                KeyNestTokens.contentMaxWidth +
                (KeyNestPlatform.isDesktopOrWeb ? 56 : 32),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
              16,
              KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
              32,
            ),
            child: SafeArea(
              top: false,
              left: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: [
                      EntryIcon(
                        vm: vm,
                        size: KeyNestDetailHeader.avatarSize * 0.66,
                        frame: (image) => KeyNestItemAvatar(
                          size: KeyNestDetailHeader.avatarSize,
                          isImage: true,
                          child: image,
                        ),
                        fallback: (context) => IconSelectorFormField(
                          size: KeyNestDetailHeader.avatarSize,
                          hue: KeyNestHue.forName(entry.label ?? ''),
                          unchanged: EntryAvatar(
                            entry: entry,
                            size: KeyNestDetailHeader.avatarSize,
                          ),
                          initialValue: SelectedIcon.fromObject(entry),
                          onSaved: (icon) {
                            icon?.when(
                              predefined: (predefined) {
                                entry.customIcon = null;
                                entry.icon.set(predefined);
                              },
                              custom: (custom) {
                                entry.customIcon = custom;
                              },
                            );
                          },
                          kdbxFile: entry.file,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: KeyNestFieldGroup(
                          margin: EdgeInsets.zero,
                          children: [
                            for (final f in _fieldKeys!)
                              if (f.item2 == commonFields.title.key)
                                _field(f, commonFields),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  KeyNestFieldGroup(
                    children: [
                      for (final f in _fieldKeys!)
                        if (f.item2 != commonFields.title.key)
                          _field(f, commonFields),
                      AddFieldButton(
                        onAddField: (result) async {
                          final key = result.key;
                          _deletedFieldKeys.remove(key);
                          if (entry.getString(key) != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  loc.entryDetailsFieldExists(key.key),
                                ),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            return;
                          }
                          final cf = commonFields[key];
                          if (cf == commonFields.otpAuth) {
                            final secret = await _askForTotpSecret(context);
                            if (secret == null) {
                              return;
                            }
                            _logger.finer('Got otp auth: $secret');
                            entry.setString(
                              key,
                              ProtectedValue.fromString(
                                secret.toUri().toString(),
                              ),
                            );
                          } else {
                            final isSensitive =
                                result.isProtected ||
                                cf?.protect == true ||
                                KeyNestItemTypeHelper.isSensitiveFieldKey(
                                  key.key,
                                  kind: result.customKind,
                                );
                            final initialVal =
                                result.initialValue ??
                                (result.customKind == CustomFieldKind.yesNo
                                    ? 'No'
                                    : CharConstants.empty);
                            entry.setString(
                              key,
                              isSensitive
                                  ? ProtectedValue.fromString(initialVal)
                                  : PlainValue(initialVal),
                            );
                            if (result.customKind != null) {
                              entry.customData['FieldType_${key.key}'] =
                                  result.customKind!.name;
                            }
                          }
                          if (!mounted) {
                            return;
                          }
                          Provider.of<Analytics>(
                            context,
                            listen: false,
                          ).events.trackAddField(key: key.key);
                          _initFields(
                            Provider.of<CommonFields>(context, listen: false),
                          );
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                  KeyNestFieldGroup(
                    children: [
                      _CategoryRow(
                        category: KeyNestItemTypeHelper.getCategory(entry),
                        onTap: () async {
                          final currentCat = KeyNestItemTypeHelper.getCategory(
                            entry,
                          );
                          final selected = await KeyNestCategoryPicker.show(
                            context,
                            selectedCategory: currentCat,
                            showAllOption: false,
                            file: entry.file,
                          );
                          if (selected != null &&
                              selected != currentCat &&
                              selected != 'All') {
                            setState(() {
                              KeyNestItemTypeHelper.setCategory(
                                entry,
                                selected,
                              );
                              context
                                      .findAncestorStateOfType<
                                        KdbxObjectSavableStateMixin
                                      >()
                                      ?.isFormDirty =
                                  true;
                            });
                          }
                        },
                      ),
                      KeyNestDestinationTile(
                        isGrouped: true,
                        file: entry.file,
                        group: entry.parent,
                        onChangeDestination: () async {
                          final dest = await KeyNestDestinationPickerSheet.show(
                            context,
                            initialFile: entry.file,
                            initialGroup: entry.parent,
                          );
                          if (dest != null && mounted) {
                            final kdbxBloc = context.read<KdbxBloc>();
                            if (dest.file != entry.file) {
                              // Fields are only written to the entry when the form
                              // is saved: take along what has been typed so far.
                              Form.of(this.context).save();
                              final isNew = widget.isNew;
                              final KdbxEntry moved;
                              if (isNew) {
                                // Nothing has been stored yet, and cancelling must
                                // not leave an empty item behind.
                                moved =
                                    await KeyNestItemTypeHelper.copyEntryToGroup(
                                      sourceEntry: entry,
                                      targetGroup: dest.group,
                                      saveImmediately: false,
                                    );
                                entry.file.deletePermanently(entry);
                              } else {
                                moved =
                                    await KeyNestItemTypeHelper.moveEntryToGroup(
                                      sourceEntry: entry,
                                      targetGroup: dest.group,
                                      kdbxBloc: kdbxBloc,
                                    );
                              }
                              if (mounted) {
                                Navigator.of(context).pushReplacement(
                                  EntryDetailsScreen.route(
                                    entry: moved,
                                    isNew: isNew,
                                    isEditing: true,
                                  ),
                                );
                              }
                            } else {
                              entry.file.move(entry, dest.group);
                              context
                                      .findAncestorStateOfType<
                                        KdbxObjectSavableStateMixin
                                      >()
                                      ?.isFormDirty =
                                  true;
                              setState(() {});
                            }
                          }
                        },
                      ),
                    ],
                  ),
                  KeyNestFieldGroup(
                    title: loc.itemDetailAttachments,
                    children: [
                      for (final attachment in entry.binaryEntries)
                        KeyNestAttachmentRow(
                          name: attachment.key.key,
                          size: loc.sizeBytes(attachment.value.value.length),
                          onTap: () => showModalBottomSheet<void>(
                            context: context,
                            builder: (context) => AttachmentBottomSheet(
                              entry: entry,
                              attachment: attachment,
                            ),
                          ),
                        ),
                      KeyNestAddRow(
                        icon: KeyNestSymbols.attachFile,
                        label: loc.entryAddAttachment,
                        onPressed: _attachFile,
                      ),
                    ],
                  ),
                  // Desktop keeps Save in view in the toolbar.
                  if (!KeyNestPlatform.isDesktopOrWeb) ...[
                    const SizedBox(height: 16),
                    FilledButton.tonalIcon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                        foregroundColor: Theme.of(
                          context,
                        ).colorScheme.onPrimaryContainer,
                      ),
                      icon: const Icon(KeyNestSymbols.check, size: 20),
                      onPressed: widget.onSavedPressed,
                      label: Text(loc.saveButtonLabel),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
    Tuple3<GlobalKey<_EntryFieldState>, KdbxKey, CommonField?> field,
    CommonFields commonFields,
  ) => EntryField(
    key: field.item1,
    fieldType: commonFields.isTotp(field.item2)
        ? FieldType.otp
        : FieldType.string,
    entry: widget.entry.entry,
    fieldKey: field.item2,
    commonField: field.item3,
    onDeleteField: _deletedFieldKeys.add,
    onChangedMetadata: () => setState(() {
      _initFields(Provider.of<CommonFields>(context, listen: false));
    }),
  );

  Future<void> _attachFile() async {
    if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
      await FilePickerWritable().openFile((fileInfo, file) async {
        final fileName = fileInfo.fileName ?? file.path;
        final bytes = await file.readAsBytes();
        await _attachFileContent(fileName, bytes);
        return fileInfo;
      });
    } else {
      final file = await openFile(acceptedTypeGroups: []);
      if (file != null) {
        final fileName = path.basename(file.path);
        final bytes = await file.readAsBytes();
        await _attachFileContent(fileName, bytes);
      }
    }
  }

  Future<void> _attachFileContent(String fileName, Uint8List bytes) async {
    final analytics = Provider.of<Analytics>(context, listen: false);
    final loc = AppLocalizations.of(context);
    final kdbxBloc = widget.entry.kdbxBloc;

    final attachmentProvider = await kdbxBloc.attachmentProviderForFileSource(
      widget.entry.entry.file,
    );

    if (bytes.lengthInBytes > 10 * 1024) {
      if (!await DialogUtils.showConfirmDialog(
        context: context,
        params: ConfirmDialogParams(
          content: loc.entryAttachmentSizeWarning,
        ),
      )) {
        analytics.events.trackAttachmentAdd(
          AttachmentAddType.canceled,
          path.extension(fileName),
          bytes.lengthInBytes,
        );
        return;
      }
    }
    analytics.events.trackAttachmentAdd(
      AttachmentAddType.success,
      path.extension(fileName),
      bytes.lengthInBytes,
    );
    await attachmentProvider.attachFile(
      entry: widget.entry.entry,
      fileName: fileName,
      bytes: bytes,
    );
  }

  Future<OtpAuth?> _askForTotpSecret(BuildContext context) async {
    Future<OtpAuth?> cleanOtpCodeCode(String totpCode) async {
      try {
        if (totpCode.startsWith(OtpAuth.URI_PREFIX)) {
          return OtpAuth.fromUri(Uri.parse(totpCode));
        }
        if (totpCode.startsWith(OtpAuth.MIGRATION_URI_PREFIX)) {
          final migration = OtpAuthMigration();
          final uris = migration.decode(totpCode);
          if (uris.length != 1) {
            final loc = AppLocalizations.of(context);
            await DialogUtils.showErrorDialog(
              context,
              loc.otpUnsupportedMigrationTitle,
              loc.otpUnsupportedMigrationBody(uris.length),
              routeAppend: 'invalidTotpMigration',
            );
            return null;
          }
          return OtpAuth.fromUri(Uri.parse(uris.first));
        }
        final value = base32Decode(totpCode);
        _logger.fine('Got totp secret with ${value.lengthInBytes} bytes.');
        return OtpAuth(secret: value);
      } catch (e, stackTrace) {
        _logger.warning('Invalid base32 code?', e, stackTrace);
        final loc = AppLocalizations.of(context);
        await DialogUtils.showSimpleAlertDialog(
          context,
          loc.otpInvalidKeyTitle,
          loc.otpInvalidKeyBody,
          routeAppend: 'totpInvalidKey',
        );
        return await _askForTotpSecret(context);
      }
    }

    if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
      try {
        _logger.finer('Opening barcode scanner.');

        final loc = AppLocalizations.of(context);
        final barcodeResult = await BarcodeScanHelper.scanBarcode(
          context,
          titleText: loc.scanQrCodeTitle,
          formats: [
            BarcodeFormat.qrCode,
            BarcodeFormat.microQRCode,
          ],
        );

        if (barcodeResult case ScanResultValid(barcode: final barcode)) {
          return await cleanOtpCodeCode(barcode.text);
        }
      } catch (e, stackTrace) {
        _logger.warning('Error during barcode scanning.', e, stackTrace);
      }
    }
    final loc = AppLocalizations.of(context);
    final totpCode = await SimplePromptDialog(
      title: loc.otpPromptTitle,
      helperText: loc.otpPromptHelperText,
    ).show(context);
    if (totpCode == null) {
      return null;
    }
    return cleanOtpCodeCode(totpCode);
  }
}

class AttachmentBottomSheet extends StatelessWidget {
  const AttachmentBottomSheet({
    super.key,
    required this.entry,
    required this.attachment,
  });

  final KdbxEntry entry;
  final MapEntry<KdbxKey, KdbxBinary> attachment;

  @override
  Widget build(BuildContext context) {
    final analytics = Provider.of<Analytics>(context);
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final error = theme.colorScheme.error;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: const Icon(KeyNestSymbols.openInNew),
              title: Text(loc.entryAttachmentOpenActionLabel),
              onTap: () async {
                analytics.events.trackAttachmentAction('open');
                final kdbxBloc = context.read<KdbxBloc>();
                Navigator.of(context).pop();
                final provider = await kdbxBloc.attachmentProviderForFileSource(
                  entry.file,
                );
                final bytes = await provider.readAttachmentBytes(
                  entry.file,
                  attachment.value,
                );
                final f = await PathUtils().saveToTempDirectory(
                  bytes,
                  dirPrefix: 'openbinary',
                  fileName: attachment.key.key,
                );
                _logger.fine('Opening ${f.path}');
                final result = await OpenFile.open(f.path);
                _logger.fine(
                  'finished opening ${result.type}: ${result.message}',
                );
              },
            ),
            ListTile(
              leading: const Icon(KeyNestSymbols.share),
              title: Text(loc.entryAttachmentShareActionLabel),
              onTap: () async {
                analytics.events.trackAttachmentAction('share');
                final kdbxBloc = context.read<KdbxBloc>();
                final navigator = Navigator.of(context);
                final provider = await kdbxBloc.attachmentProviderForFileSource(
                  entry.file,
                );
                final bytes = await provider.readAttachmentBytes(
                  entry.file,
                  attachment.value,
                );
                final mimeType =
                    lookupMimeType(
                      attachment.key.key,
                      headerBytes: bytes.length > defaultMagicNumbersMaxLength
                          ? Uint8List.sublistView(
                              bytes,
                              0,
                              defaultMagicNumbersMaxLength,
                            )
                          : null,
                    ) ??
                    'application/octet-stream';
                _logger.fine('Opening attachment with mimeType $mimeType');

                final tempDir = await PathUtils().getTemporaryDirectory();
                final f = await tempDir.childFile(attachment.key.key).create();
                await f.writeAsBytes(bytes);

                try {
                  await SharePlus.instance.share(
                    ShareParams(
                      files: [
                        XFile(f.path, mimeType: mimeType),
                      ],
                      subject: loc.entryAttachmentShareSubject,
                    ),
                  );
                } finally {
                  unawaited(f.delete());
                }

                if (context.mounted) {
                  navigator.pop();
                }
              },
            ),
            if (!KeyNestPlatform.isWeb)
              ListTile(
                leading: const Icon(KeyNestSymbols.save),
                title: Text(loc.entryAttachmentSaveActionLabel),
                onTap: () async {
                  analytics.events.trackAttachmentAction('saveToDevice');
                  final kdbxBloc = context.read<KdbxBloc>();
                  final saveButtonText = loc.saveButtonLabel;
                  Navigator.of(context).pop();
                  final provider = await kdbxBloc
                      .attachmentProviderForFileSource(
                        entry.file,
                      );
                  final bytes = await provider.readAttachmentBytes(
                    entry.file,
                    attachment.value,
                  );
                  if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
                    await FilePickerWritable().openFileForCreate(
                      fileName: attachment.key.key,
                      writer: (file) async {
                        _logger.fine('Opening ${file.path}');
                        await file.writeAsBytes(bytes);
                      },
                    );
                  } else {
                    final saveLocation = await getSaveLocation(
                      suggestedName: attachment.key.key,
                      confirmButtonText: saveButtonText,
                    );
                    if (saveLocation != null) {
                      final outputFile = io.File(saveLocation.path);
                      await outputFile.writeAsBytes(bytes);
                    }
                  }
                },
              ),
            ListTile(
              leading: Icon(KeyNestSymbols.delete, color: error),
              title: Text(
                loc.entryAttachmentRemoveActionLabel,
                style: TextStyle(color: error),
              ),
              onTap: () async {
                analytics.events.trackAttachmentAction('remove');
                final navigator = Navigator.of(context);
                final confirm = await DialogUtils.showConfirmDialog(
                  context: context,
                  params: ConfirmDialogParams(
                    content: loc.entryAttachmentRemoveConfirm(
                      attachment.key.key,
                    ),
                    destructive: true,
                  ),
                );
                if (context.mounted) {
                  navigator.pop();
                }
                if (confirm) {
                  entry.removeBinary(attachment.key);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.category, required this.onTap});

  final String category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return KeyNestFieldRow(
      label: context.loc.commonCategory,
      icon: KeyNestSymbols.category,
      value: Text(storedNameLabel(context.loc, category)),
      showCopyHint: false,
      onTap: onTap,
      actions: [
        Padding(
          padding: EdgeInsets.only(
            right: KeyNestPlatform.isDesktopOrWeb ? 7 : 10,
          ),
          child: Icon(
            KeyNestSymbols.expandMore,
            size: KeyNestPlatform.isDesktopOrWeb ? 18 : 22,
            color: KeyNestTokens.textSecondaryFor(isDark),
          ),
        ),
      ],
    );
  }
}

class AddFieldButton extends StatelessWidget {
  const AddFieldButton({super.key, required this.onAddField});

  final void Function(KeyNestAddFieldResult result) onAddField;

  @override
  Widget build(BuildContext context) {
    return KeyNestAddRow(
      label: context.loc.entryAddField,
      onPressed: () async {
        final result = await KeyNestAddFieldSheet.show(context);
        if (result != null) {
          onAddField(result);
        }
      },
    );
  }
}

/// Whether text in this field may run over several lines.
bool _isMultilineField(KdbxKey key, String? text) =>
    RegExp('note|comment|desc|address').hasMatch(key.key.toLowerCase()) ||
    (text?.contains('\n') ?? false);

class EntryField extends StatefulWidget {
  const EntryField({
    super.key,
    required this.fieldType,
    required this.entry,
    required this.fieldKey,
    this.commonField,
    this.onDeleteField,
    required this.onChangedMetadata,
  });

  final FieldType fieldType;
  final KdbxEntry entry;
  final KdbxKey fieldKey;
  final CommonField? commonField;
  final void Function(KdbxKey key)? onDeleteField;
  final VoidCallback onChangedMetadata;

  @override
  _EntryFieldState createState() =>
      // ignore: no_logic_in_create_state
      fieldType == FieldType.otp ? _OtpEntryFieldState() : _EntryFieldState();
}

enum EntryAction {
  copy,
  copyRawData,
  editOtp,
  rename,
  protect,
  delete,
  show,
  passwordGenerator,
  generateEmail,
  passwordHistory,
}

abstract class FieldDelegate {
  Future<void> generatePassword();

  Future<void> openUrl();
}

class _EntryFieldState extends State<EntryField>
    with StreamSubscriberMixin, TaskStateMixin
    implements FieldDelegate {
  final GlobalKey _formFieldKey = GlobalKey();
  late TextEditingController _controller;
  bool _isValueObscured = false;
  final FocusNode _focusNode = FocusNode();
  late CommonFields _commonFields;

  IntentActionRegistration? _keyboardRegistration;

  StringValue? get _fieldValue => widget.entry.getString(widget.fieldKey);

  set _fieldValue(StringValue? value) {
    widget.entry.setString(widget.fieldKey, value);
  }

  CustomFieldKind? get _customKind {
    if (widget.commonField != null) {
      return null;
    }
    final raw = widget.entry.customData['FieldType_${widget.fieldKey.key}'];
    if (raw != null && raw.isNotEmpty) {
      final cdLower = raw.toLowerCase();
      if (cdLower == 'boolean' ||
          cdLower == 'switch' ||
          cdLower == 'bool' ||
          cdLower == 'yesno') {
        return CustomFieldKind.yesNo;
      }
      final match = CustomFieldKind.values.firstWhereOrNull(
        (k) => k.name.toLowerCase() == cdLower,
      );
      if (match != null) {
        return match;
      }
    }
    return KeyNestCustomFieldSheet.resolveFieldKind(
      widget.entry,
      widget.fieldKey.key,
      value: _fieldValue?.getText(),
      isProtected: _fieldValue is ProtectedValue,
    );
  }

  bool get _isProtected => _fieldValue == null
      ? (widget.commonField?.protect == true ||
            KeyNestItemTypeHelper.isSensitiveFieldKey(
              widget.fieldKey.key,
              kind: _customKind,
            ))
      : (_fieldValue is ProtectedValue ||
            KeyNestItemTypeHelper.isSensitiveFieldKey(
              widget.fieldKey.key,
              kind: _customKind,
            ));

  bool _controllerInitialized = false;

  String? get _valueCurrent =>
      (_controllerInitialized ? _controller.text : null) ??
      _fieldValue?.getText() ??
      widget.entry.getString(widget.fieldKey)?.getText();

  final GlobalKey<HighlightWidgetState> _highlightWidgetKey =
      GlobalKey<HighlightWidgetState>();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_focusNodeChanged);
    _initController();
  }

  void _initController({bool? obscuredOverride}) {
    _isValueObscured = obscuredOverride ?? _isProtected;
    final initialText = _fieldValue?.getText() ?? CharConstants.empty;
    if (_controllerInitialized) {
      if (_controller.text != initialText) {
        _controller.text = initialText;
      }
    } else {
      _controller = TextEditingController(text: initialText);
      _controllerInitialized = true;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _commonFields = Provider.of<CommonFields>(context);
    if (widget.fieldKey == _commonFields.password.key) {
      _keyboardRegistration?.dispose();
      final keyboardShortcutEvents = context.watch<KeyboardShortcutEvents>();
      _keyboardRegistration = keyboardShortcutEvents.registerActions({
        GeneratePassword: CallbackAction(onInvoke: (_) => _generatePassword()),
      });
    }
  }

  void _focusNodeChanged() {
    if (!_isProtected) {
      return;
    }
    if (!_focusNode.hasFocus) {
      _fieldValue = ProtectedValue.fromString(_controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    _logger.finer('building ${widget.fieldKey} ($_isValueObscured)');
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final isTitle = widget.fieldKey == KdbxKeyCommon.TITLE;
    final isTall =
        widget.fieldType == FieldType.string &&
        _isMultilineField(widget.fieldKey, _controller.text);
    // Beside a field of many lines the icon and the menu stay at its top.
    final topInset = EdgeInsets.only(top: isTall ? 10 : 0);
    return Dismissible(
      key: ValueKey(widget.fieldKey),
      background: Container(
        alignment: Alignment.centerLeft,
        color: KeyNestTokens.selection(isDark),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: <Widget>[
            Icon(
              KeyNestSymbols.contentCopy,
              size: 21,
              color: KeyNestTokens.onSelection(isDark),
            ),
            const SizedBox(width: 16),
            Flexible(
              child: Text(
                loc.swipeCopyField,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: KeyNestTokens.onSelection(isDark),
                ),
              ),
            ),
          ],
        ),
      ),
      confirmDismiss: (direction) async {
        await copyValue();
        return false;
      },
      child: HighlightWidget(
        key: _highlightWidgetKey,
        childOnHighlight: Text(
          loc.doneCopiedField,
          style: theme.textTheme.labelLarge?.copyWith(
            color: KeyNestTokens.onSelection(isDark),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            isDesktop ? 10 : 12,
            isDesktop ? 8 : 4,
            isDesktop ? 8 : 10,
          ),
          child: Row(
            crossAxisAlignment: isTall
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: <Widget>[
              // The item's own icon stands in front of its title.
              if (!isTitle)
                Padding(
                  padding: topInset,
                  child: KeyNestFieldGlyph(
                    widget.fieldType == FieldType.otp
                        ? KeyNestSymbols.timer
                        : keyNestFieldIcon(widget.fieldKey.key),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.fieldType != FieldType.otp &&
                        _customKind != null &&
                        (_customKind == CustomFieldKind.yesNo ||
                            _customKind == CustomFieldKind.date)) ...[
                      _buildFieldLabel(theme),
                      const SizedBox(height: 2),
                    ],
                    _buildEntryFieldEditor(),
                  ],
                ),
              ),
              Container(
                width: isDesktop ? 34 : 42,
                height: isDesktop ? 34 : 42,
                alignment: Alignment.center,
                child: AnimatedCrossFade(
                  duration: KeyNestMotion.effects.duration,
                  firstChild: KeyNestPopupMenuButton<EntryAction>(
                    padding: EdgeInsets.zero,
                    icon: Icon(
                      KeyNestSymbols.moreVert,
                      size: isDesktop ? 18 : 22,
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                    offset: const Offset(0, 32),
                    onSelected: _handleMenuEntrySelected,
                    itemBuilder: _buildMenuEntries,
                  ),
                  secondChild: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: KeyNestLoader(),
                  ),
                  crossFadeState: task == null
                      ? CrossFadeState.showFirst
                      : CrossFadeState.showSecond,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(ThemeData theme) => Row(
    children: [
      Flexible(
        child: Text(
          widget.commonField?.displayName ?? widget.fieldKey.key,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: KeyNestTokens.textSecondaryFor(
              theme.brightness == Brightness.dark,
            ),
          ),
        ),
      ),
      if (_isProtected) ...[
        const SizedBox(width: 5),
        Tooltip(
          message: context.loc.entryDetailsProtected,
          child: Icon(
            KeyNestSymbols.lock,
            size: 12,
            color: KeyNestTokens.textTertiaryFor(
              theme.brightness == Brightness.dark,
            ),
          ),
        ),
      ],
    ],
  );

  Future<void> _handleMenuEntrySelected(EntryAction entryAction) async {
    switch (entryAction) {
      case EntryAction.copy:
        await copyValue();
        break;
      case EntryAction.copyRawData:
        // only used by [_OtpEntryFieldState]
        throw UnsupportedError('Field does not support this action.');
      case EntryAction.editOtp:
        // only used by [_OtpEntryFieldState]
        throw UnsupportedError('Field does not support this action.');
      case EntryAction.rename:
        final loc = AppLocalizations.of(context);
        final key = await SimplePromptDialog(
          title: loc.entryRenameFieldPromptTitle,
          labelText: loc.entryRenameFieldPromptLabel,
          initialValue: widget.fieldKey.key,
        ).show(context);
        if (key != null &&
            key.trim().isNotEmpty &&
            key.trim() != widget.fieldKey.key) {
          final trimmedNewKey = key.trim();
          final oldCustomType =
              widget.entry.customData['FieldType_${widget.fieldKey.key}'];
          widget.entry.renameKey(widget.fieldKey, KdbxKey(trimmedNewKey));
          if (oldCustomType != null) {
            widget.entry.customData['FieldType_$trimmedNewKey'] = oldCustomType;
            widget.entry.customData['FieldType_${widget.fieldKey.key}'] = '';
          }
          widget.onChangedMetadata();
        }
        break;
      case EntryAction.passwordGenerator:
        await _launchPasswordGenerator();
        break;
      case EntryAction.protect:
        setState(() {
          if (_isProtected) {
            _fieldValue = PlainValue(_valueCurrent ?? CharConstants.empty);
            _initController(obscuredOverride: false);
          } else {
            _fieldValue = ProtectedValue.fromString(
              _valueCurrent ?? CharConstants.empty,
            );
            _initController(obscuredOverride: true);
          }
        });
        break;
      case EntryAction.delete:
        final loc = context.loc;
        final fieldName =
            widget.commonField?.displayName ?? widget.fieldKey.key;
        final confirmed = await DialogUtils.showConfirmDialog(
          context: context,
          params: ConfirmDialogParams(
            title: loc.entryDetailsDeleteFieldTitle,
            content: loc.entryDetailsDeleteFieldConfirm(fieldName),
            positiveButtonText: loc.deleteAction,
            negativeButtonText: loc.cancel,
            destructive: true,
          ),
        );
        if (confirmed != true) {
          break;
        }
        widget.onDeleteField?.call(widget.fieldKey);
        widget.entry.removeString(widget.fieldKey);
        widget.entry.customData['FieldType_${widget.fieldKey.key}'] = '';
        if (widget.fieldKey == KdbxKey('Tags')) {
          widget.entry.tags.remove();
        }
        widget.onChangedMetadata();
        break;
      case EntryAction.show:
        FullScreenHud.show(context, (context) {
          return FullScreenHud(
            value: _valueCurrent ?? CharConstants.empty,
          );
        });
        break;
      case EntryAction.generateEmail:
        break;
      case EntryAction.passwordHistory:
        await KeyNestPasswordHistorySheet.show(
          context,
          widget.entry,
          onRestore: (restored) {
            setState(() {
              _controller.text = restored;
              _fieldValue = ProtectedValue.fromString(restored);
              _initController();
            });
            widget.onChangedMetadata();
          },
        );
        break;
    }
  }

  List<PopupMenuEntry<EntryAction>> _buildMenuEntries(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return <PopupMenuEntry<EntryAction>>[
      PopupMenuItem(
        value: EntryAction.copy,
        child: _MenuLabel(
          icon: KeyNestSymbols.contentCopy,
          text: loc.swipeCopyField,
        ),
      ),
      if (widget.fieldKey == KdbxKeyCommon.PASSWORD) ...[
        PopupMenuItem(
          value: EntryAction.passwordHistory,
          child: _MenuLabel(
            icon: KeyNestSymbols.history,
            text: loc.entryDetailsPasswordHistory,
          ),
        ),
      ],
      const PopupMenuDivider(),
      PopupMenuItem(
        value: EntryAction.rename,
        child: _MenuLabel(
          icon: KeyNestSymbols.edit,
          text: loc.fieldRename,
        ),
      ),
      PopupMenuItem(
        value: EntryAction.passwordGenerator,
        child: _MenuLabel(
          icon: KeyNestSymbols.shuffle,
          text: loc.generatePassword,
        ),
      ),
      PopupMenuItem(
        value: EntryAction.protect,
        child: _MenuLabel(
          icon: _isProtected
              ? KeyNestSymbols.noEncryption
              : KeyNestSymbols.enhancedEncryption,
          text: _isProtected ? loc.fieldUnprotect : loc.fieldProtect,
        ),
      ),
      if (widget.fieldKey != KdbxKeyCommon.TITLE)
        PopupMenuItem(
          value: EntryAction.delete,
          child: _MenuLabel(
            icon: KeyNestSymbols.delete,
            text: loc.deleteAction,
            isDestructive: true,
          ),
        ),
      PopupMenuItem(
        value: EntryAction.show,
        child: _MenuLabel(
          icon: KeyNestSymbols.qrCodeScanner,
          text: loc.fieldPresent,
        ),
      ),
    ];
  }

  @override
  Future<void> openUrl() async {
    context.events.trackEntryAction(EntryActionType.openUrl);
    final url = _valueCurrent!;
    final loc = AppLocalizations.of(context);
    final normalizedUrl = DialogUtils.normalizeUrl(url);
    String? openError;
    try {
      _logger.finer('Opening url $url ($normalizedUrl)');
      if (await DialogUtils.openUrl(normalizedUrl)) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(loc.launchedUrl(url)),
              duration: const Duration(milliseconds: 1800),
            ),
          );
      } else {
        openError = loc.unableToLaunchUrlNoHandler;
      }
    } catch (e, stackTrace) {
      openError = e.toString();
      _logger.severe('Unable to open url, $url', e, stackTrace);
    }
    if (openError != null) {
      await DialogUtils.showErrorDialog(
        context,
        loc.unableToLaunchUrlTitle,
        loc.unableToLaunchUrlDescription(url, openError),
      );
    }
  }

  @override
  Future<void> generatePassword() => _generatePassword();

  Future<void> _generatePassword() async {
    context.events.trackEntryAction(EntryActionType.generatePassword);
    final appData = await Provider.of<AppDataBloc>(
      context,
      listen: false,
    ).store.load();
    if (!mounted) {
      return;
    }
    final characterSets = CharacterSet.characterSetFromIds(
      appData.passwordGeneratorCharacterSets,
    );
    if (characterSets.isEmpty) {
      characterSets.addAll([CharacterSet.alphaNumeric, CharacterSet.numeric]);
    }
    final length = appData.passwordGeneratorLength ?? 16;
    _generatedPassword(
      PasswordGenerator.singleton().generatePassword(
        CharacterSetCollection(characterSets.toList()),
        length,
      ),
    );
  }

  Future<void> _launchPasswordGenerator() async {
    final password = await Navigator.of(
      context,
    ).push(PasswordGeneratorScreen.route(finishButton: FinishButtonStyle.done));
    if (password != null && mounted) {
      setState(() {
        _generatedPassword(password);
      });
    }
  }

  void _generatedPassword(String password) {
    setState(() {
      _isValueObscured = false;
      _controller.text = password;
      _fieldValue = ProtectedValue.fromString(_controller.text);
      _controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _controller.text.length,
      );
      _focusNode.requestFocus();
    });
    copyValue();
  }

  Future<bool> copyValue() async {
    _highlightWidgetKey.currentState!.triggerHighlight();
    Provider.of<Analytics>(
      context,
      listen: false,
    ).events.trackCopyField(key: widget.fieldKey.key);
    final val = _valueCurrent ?? CharConstants.empty;
    final lbl = widget.commonField?.displayName ?? widget.fieldKey.key;
    if (_isProtected) {
      await SecurityService.copySensitive(
        context,
        val,
        label: lbl,
      );
    } else {
      await SecurityService.copyNonSensitive(
        context,
        val,
        label: lbl,
      );
    }
    return true;
  }

  Widget _buildEntryFieldEditor() {
    if (_customKind == CustomFieldKind.yesNo) {
      return _buildSwitchEntryFieldEditor();
    }
    if (_customKind == CustomFieldKind.date) {
      return _buildDateEntryFieldEditor();
    }
    return _buildStringEntryFieldEditor();
  }

  Widget _buildDateEntryFieldEditor() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentValue = _valueCurrent ?? _fieldValue?.getText() ?? '';

    return InkWell(
      borderRadius: BorderRadius.circular(KeyNestTokens.radiusSegment),
      onTap: () async {
        DateTime? initialDate;
        if (currentValue.isNotEmpty) {
          initialDate = DateTime.tryParse(currentValue.trim());
        }
        final picked = await showDatePicker(
          context: context,
          initialDate: initialDate ?? DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
        );
        if (picked != null && mounted) {
          final formatted =
              '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
          setState(() {
            _controller.text = formatted;
            _fieldValue = PlainValue(formatted);
          });
          final detailsState = context
              .findAncestorStateOfType<_EntryDetailsScreenState>();
          if (detailsState != null && !detailsState.isFormDirty) {
            detailsState.setState(() => detailsState.isFormDirty = true);
          }
          widget.onChangedMetadata();
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Expanded(
              child: Text(
                currentValue.isNotEmpty
                    ? currentValue
                    : context.loc.entryDetailsPickDate,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: currentValue.isNotEmpty
                      ? KeyNestTokens.textPrimaryFor(isDark)
                      : KeyNestTokens.textTertiaryFor(isDark),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              KeyNestSymbols.calendarToday,
              size: 20,
              color: KeyNestTokens.textSecondaryFor(isDark),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchEntryFieldEditor() {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentValue = _valueCurrent ?? _fieldValue?.getText() ?? '';
    final isTrue = KeyNestCustomFieldSheet.isTruthy(currentValue);

    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: 8,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                isTrue
                    ? loc.entryDetailsSwitchEnabled
                    : loc.entryDetailsSwitchDisabled,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: KeyNestTokens.textPrimaryFor(isDark),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: ShapeDecoration(
                  shape: const StadiumBorder(),
                  color: isTrue
                      ? KeyNestTokens.selection(isDark)
                      : theme.colorScheme.surfaceContainerHighest,
                ),
                child: Text(
                  isTrue ? loc.entryDetailsSwitchOn : loc.entryDetailsSwitchOff,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: isTrue
                        ? KeyNestTokens.onSelection(isDark)
                        : KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Switch.adaptive(
          value: isTrue,
          onChanged: (val) {
            setState(() {
              final newText = KeyNestCustomFieldSheet.boolToString(
                val,
                originalValue: currentValue,
              );
              _controller.text = newText;
              _fieldValue = PlainValue(newText);
            });
            final detailsState = context
                .findAncestorStateOfType<_EntryDetailsScreenState>();
            if (detailsState != null && !detailsState.isFormDirty) {
              detailsState.setState(() => detailsState.isFormDirty = true);
            }
            widget.onChangedMetadata();
          },
        ),
      ],
    );
  }

  Widget _buildStringEntryFieldEditor() {
    return StringEntryFieldEditor(
      label: _buildFieldLabel(Theme.of(context)),
      onSaved: (value) {
        final trimmed = value?.trim();
        final isRecordEntry =
            KeyNestItemTypeHelper.getItemType(widget.entry) ==
                KeyNestItemType.record ||
            widget.entry.getString(KdbxKey('RecordType')) != null ||
            widget.entry.getString(KdbxKey('ItemCategory'))?.getText() ==
                'Record';
        final isRemovableOptional =
            !isRecordEntry &&
            widget.commonField != null &&
            (widget.fieldKey == KdbxKey('Notes') ||
                (widget.fieldKey != KdbxKeyCommon.TITLE &&
                    widget.fieldKey != KdbxKeyCommon.PASSWORD &&
                    widget.fieldKey != KdbxKeyCommon.USER_NAME));
        if (value == null ||
            (trimmed != null && trimmed.isEmpty && isRemovableOptional)) {
          widget.onDeleteField?.call(widget.fieldKey);
          widget.entry.removeString(widget.fieldKey);
          widget.entry.customData['FieldType_${widget.fieldKey.key}'] = '';
          if (widget.fieldKey == KdbxKey('Tags')) {
            widget.entry.tags.remove();
          }
        } else {
          final newValue = _isProtected
              ? ProtectedValue.fromString(value)
              : PlainValue(value);
          _fieldValue = newValue;
          if (widget.fieldKey == KdbxKey('Tags')) {
            if (value.trim().isEmpty) {
              widget.entry.tags.remove();
            } else {
              widget.entry.tags.set(value);
            }
          }
        }
      },
      fieldKey: widget.fieldKey,
      commonField: widget.commonField,
      controller: _controller,
      formFieldKey: _formFieldKey,
      focusNode: _focusNode,
      delegate: this,
      isProtected: _isProtected,
      isObscured: _isProtected && _isValueObscured,
      onToggleObscured: () {
        setState(() {
          _isValueObscured = !_isValueObscured;
        });
      },
    );
  }

  @override
  void dispose() {
    _logger.fine(
      'EntryFieldState.dispose() - ${widget.key} (${widget.fieldKey})',
    );
    _keyboardRegistration?.dispose();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}

class _OtpEntryFieldState extends _EntryFieldState with WidgetsBindingObserver {
  Timer? _timer;
  int? _currentStep;

  String _currentOtp = CharConstants.empty;

  String? _errorMessage;

  /// elapsed seconds since the last period change.
  int _elapsed = 0;

  /// period in seconds how often the otp changes.
  int _period = 30;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _startTimer();
    } else {
      _stopTimer();
    }
  }

  void _startTimer() {
    if (_timer != null && _timer!.isActive) {
      return;
    }
    _updateOtp();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateOtp();
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  String get _valueCurrent =>
      widget.entry.getString(widget.fieldKey)?.getText() ?? CharConstants.empty;

  OtpAuth _getOtpAuth() {
    final value = widget.entry.getString(widget.fieldKey)?.getText();
    if (value == null || value.isEmpty) {
      return throw FormatException(context.loc.entryDetailsOtpNoData);
    }
    final parsed = EntryTotpHelper.parseOtpAuth(value, entry: widget.entry);
    if (parsed != null) {
      return parsed;
    }
    // Without the value: this is logged and shown on the screen.
    throw FormatException(context.loc.entryDetailsOtpUnknownFormat);
  }

  void _updateOtp({bool force = false}) {
    try {
      final now = clock.now().millisecondsSinceEpoch;
      final nowSec = now ~/ 1000;
      final currentPeriod = _period > 0 ? _period : 30;
      final step = nowSec ~/ currentPeriod;

      if (force || _currentStep != step || _currentOtp.isEmpty) {
        final otpAuth = _getOtpAuth();
        final secretBase32 = base32Encode(otpAuth.secret);
        _logger.fine('uri: $otpAuth');
        final totpCode = OTP.generateTOTPCodeString(
          secretBase32,
          now,
          algorithm: otpAuth.algorithm,
          length: otpAuth.digits,
          interval: otpAuth.period,
          // do not pad OTP secret if it is not of correct length.
          isGoogle: true,
        );
        _currentStep = step;
        _period = otpAuth.period > 0 ? otpAuth.period : 30;
        _currentOtp = totpCode;
      }
      setState(() {
        final activePeriod = _period > 0 ? _period : 30;
        _elapsed = nowSec % activePeriod;
        _errorMessage = null;
      });
    } on FormatException catch (e, stackTrace) {
      _logger.severe(
        'Error while decoding otpauth url for ${widget.fieldKey}.',
        e,
        stackTrace,
      );
      final loc = AppLocalizations.of(context);
      setState(() {
        _currentOtp = CharConstants.empty;
        _errorMessage = loc.otpErrorMessageGeneration(e.message);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_timer == null) {
      _startTimer();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopTimer();
    super.dispose();
  }

  @override
  Future<bool> copyValue() async {
    _logger.finer('Copying OTP value.');
    _highlightWidgetKey.currentState!.triggerHighlight();
    Provider.of<Analytics>(
      context,
      listen: false,
    ).events.trackCopyField(key: widget.fieldKey.key);
    await SecurityService.copySensitive(
      context,
      _currentOtp,
      label: context.loc.entryDetailsOtpCode,
    );
    return true;
  }

  @override
  Widget _buildEntryFieldEditor() {
    if (_errorMessage != null) {
      return Row(
        children: [
          Expanded(
            child: Text(
              _errorMessage!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
          KeyNestRowAction(
            icon: KeyNestSymbols.edit,
            tooltip: context.loc.entryDetailsEditTotp,
            onPressed: _showEditTotpDialog,
          ),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: OtpFieldEntryEditor(
            period: _period,
            elapsed: _elapsed,
            otpCode: _currentOtp,
          ),
        ),
        const SizedBox(width: 6),
        KeyNestRowAction(
          icon: KeyNestSymbols.edit,
          tooltip: context.loc.entryDetailsEditTotp,
          onPressed: _showEditTotpDialog,
        ),
      ],
    );
  }

  @override
  Future<void> _handleMenuEntrySelected(EntryAction entryAction) async {
    if (entryAction == EntryAction.copyRawData) {
      await SecurityService.copySensitive(
        context,
        _valueCurrent,
        label: context.loc.entryDetailsRawOtpSecret,
      );
      return;
    }
    if (entryAction == EntryAction.editOtp) {
      await _showEditTotpDialog();
      return;
    }
    if (entryAction == EntryAction.protect) {
      setState(() {
        final currentVal = _valueCurrent;
        if (_isProtected) {
          _fieldValue = PlainValue(currentVal);
        } else {
          _fieldValue = ProtectedValue.fromString(currentVal);
        }
        widget.entry.setString(widget.fieldKey, _fieldValue);
      });
      widget.onChangedMetadata();
      return;
    }
    return super._handleMenuEntrySelected(entryAction);
  }

  Future<void> _showEditTotpDialog() async {
    final loc = context.loc;
    String currentSecret = '';
    int currentDigits = 6;
    int currentPeriod = 30;
    String currentAlgorithm = 'SHA1';

    try {
      final currentAuth = _getOtpAuth();
      currentSecret = base32Encode(currentAuth.secret);
      currentDigits = currentAuth.digits;
      currentPeriod = currentAuth.period;
      currentAlgorithm = currentAuth.algorithm.name.toUpperCase();
    } catch (_) {
      currentSecret = _valueCurrent;
    }

    final secretController = TextEditingController(text: currentSecret);
    final periodController = TextEditingController(
      text: currentPeriod.toString(),
    );
    final digitsController = TextEditingController(
      text: currentDigits.toString(),
    );
    String selectedAlgorithm = currentAlgorithm.toUpperCase();
    bool isProtected = _isProtected;
    final formKey = GlobalKey<FormState>();

    // Codes often come with their own settings; those win over the defaults.
    void adoptSettingsOf(String text) {
      final parsed = TotpQrData.parse(text);
      if (parsed == null || !text.contains('=')) {
        return;
      }
      digitsController.text = parsed.digits.toString();
      periodController.text = parsed.period.toString();
      selectedAlgorithm = parsed.algorithm.toUpperCase();
    }

    try {
      final updated = await showDialog<bool>(
        context: context,
        builder: (dialogCtx) => StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              insetPadding: KeyNestDialogDefaults.insetPadding,
              title: KeyNestDialogTitle(
                title: loc.entryDetailsEditTotp,
                icon: KeyNestSymbols.timer,
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: secretController,
                        onChanged: (text) {
                          if (text.trim().toLowerCase().startsWith(
                            'otpauth://',
                          )) {
                            setDialogState(() => adoptSettingsOf(text));
                          }
                        },
                        decoration: InputDecoration(
                          labelText: loc.entryDetailsTotpSecretLabel,
                          filled: true,
                          suffixIcon: IconButton(
                            icon: const Icon(KeyNestSymbols.qrCodeScanner),
                            tooltip: loc.shareCodeInputDialogScan,
                            onPressed: () async {
                              final barcodeResult =
                                  await BarcodeScanHelper.scanBarcode(
                                    context,
                                    titleText: loc.itemDetailScanTotpTitle,
                                    formats: const [
                                      BarcodeFormat.qrCode,
                                      BarcodeFormat.microQRCode,
                                    ],
                                  );
                              if (barcodeResult case ScanResultValid(
                                barcode: final barcode,
                              )) {
                                final text = barcode.text.trim();
                                final isUri = text.toLowerCase().startsWith(
                                  'otpauth://',
                                );
                                setDialogState(() {
                                  secretController.text = isUri
                                      ? text
                                      : (TotpQrData.parse(text)?.secret ??
                                            text);
                                  adoptSettingsOf(text);
                                });
                              }
                            },
                          ),
                        ),
                        validator: (val) {
                          final trimmed = val?.trim() ?? '';
                          if (trimmed.isEmpty) {
                            return loc.itemDetailTotpSecretMissing;
                          }
                          if (trimmed.toLowerCase().startsWith('otpauth://')) {
                            final uri = Uri.tryParse(trimmed);
                            if (uri == null ||
                                uri.scheme.toLowerCase() != 'otpauth') {
                              return loc.entryDetailsTotpInvalidUri;
                            }
                            if (uri.host.toLowerCase() != 'totp') {
                              return loc.entryDetailsTotpNotTimeBased;
                            }
                            if ((uri.queryParameters['secret'] ?? '')
                                .trim()
                                .isEmpty) {
                              return loc.entryDetailsTotpMissingSecret;
                            }
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: digitsController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: loc.itemDetailTotpDigits,
                                filled: true,
                              ),
                              validator: (val) {
                                final n = int.tryParse(val ?? '');
                                if (n == null || n < 4 || n > 10) {
                                  return loc.entryDetailsTotpInvalidNumber;
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: periodController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: loc.entryDetailsTotpPeriodSeconds,
                                filled: true,
                              ),
                              validator: (val) {
                                final n = int.tryParse(val ?? '');
                                if (n == null || n < 5 || n > 300) {
                                  return loc.entryDetailsTotpInvalidNumber;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        key: ValueKey(selectedAlgorithm),
                        initialValue:
                            [
                              'SHA1',
                              'SHA256',
                              'SHA512',
                            ].contains(selectedAlgorithm)
                            ? selectedAlgorithm
                            : 'SHA1',
                        decoration: InputDecoration(
                          labelText: loc.itemDetailTotpAlgorithm,
                          filled: true,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: 'SHA1',
                            child: Text(
                              loc.itemDetailTotpAlgorithmDefault('SHA1'),
                            ),
                          ),
                          const DropdownMenuItem(
                            value: 'SHA256',
                            child: Text('SHA256'),
                          ),
                          const DropdownMenuItem(
                            value: 'SHA512',
                            child: Text('SHA512'),
                          ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setDialogState(() => selectedAlgorithm = val);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(loc.fieldProtect),
                        subtitle: Text(loc.entryDetailsTotpProtectHint),
                        value: isProtected,
                        onChanged: (val) {
                          setDialogState(() => isProtected = val ?? false);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(false),
                  child: Text(loc.cancel),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.of(dialogCtx).pop(true);
                    }
                  },
                  child: Text(loc.saveButtonLabel),
                ),
              ],
            );
          },
        ),
      );

      if (updated == true && mounted) {
        final inputSecret = secretController.text.trim();
        final digits = int.tryParse(digitsController.text.trim()) ?? 6;
        final period = int.tryParse(periodController.text.trim()) ?? 30;
        String finalUri;
        if (inputSecret.toLowerCase().startsWith(OtpAuth.URI_PREFIX)) {
          final parsedUri = Uri.tryParse(inputSecret);
          if (parsedUri != null) {
            final updatedParams = <String, String>{
              ...parsedUri.queryParameters,
              'digits': digits.toString(),
              'period': period.toString(),
              'algorithm': selectedAlgorithm,
            };
            finalUri = parsedUri
                .replace(
                  scheme: 'otpauth',
                  host: 'totp',
                  queryParameters: updatedParams,
                )
                .toString();
          } else {
            finalUri = inputSecret;
          }
        } else {
          final cleanSecret = inputSecret.replaceAll(' ', '').toUpperCase();
          final label = Uri.encodeComponent(widget.entry.label ?? 'KeyNest');
          finalUri =
              'otpauth://totp/$label?secret=$cleanSecret&digits=$digits&period=$period&algorithm=$selectedAlgorithm';
        }

        setState(() {
          _fieldValue = isProtected
              ? ProtectedValue.fromString(finalUri)
              : PlainValue(finalUri);
          widget.entry.setString(widget.fieldKey, _fieldValue);
          // The code of the old secret must not stay until the period ends.
          _updateOtp(force: true);
        });
        widget.onChangedMetadata();
      }
    } finally {
      secretController.text = '';
      secretController.dispose();
      periodController.dispose();
      digitsController.dispose();
    }
  }

  @override
  List<PopupMenuEntry<EntryAction>> _buildMenuEntries(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return [
      PopupMenuItem(
        value: EntryAction.copy,
        child: _MenuLabel(
          icon: KeyNestSymbols.contentCopy,
          text: loc.swipeCopyField,
        ),
      ),
      PopupMenuItem(
        value: EntryAction.copyRawData,
        child: _MenuLabel(
          icon: KeyNestSymbols.code,
          text: loc.otpCopySecretActionLabel,
        ),
      ),
      const PopupMenuDivider(),
      PopupMenuItem(
        value: EntryAction.editOtp,
        child: _MenuLabel(
          icon: KeyNestSymbols.edit,
          text: loc.entryDetailsEditTotp,
        ),
      ),
      PopupMenuItem(
        value: EntryAction.protect,
        child: _MenuLabel(
          icon: _isProtected
              ? KeyNestSymbols.noEncryption
              : KeyNestSymbols.enhancedEncryption,
          text: _isProtected ? loc.fieldUnprotect : loc.fieldProtect,
        ),
      ),
      PopupMenuItem(
        value: EntryAction.delete,
        child: _MenuLabel(
          icon: KeyNestSymbols.delete,
          text: loc.deleteAction,
          isDestructive: true,
        ),
      ),
    ];
  }
}

class _MenuLabel extends StatelessWidget {
  const _MenuLabel({
    required this.icon,
    required this.text,
    this.isDestructive = false,
  });

  final IconData icon;
  final String text;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? Theme.of(context).colorScheme.error : null;
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Flexible(
          child: Text(text, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}

class StringEntryFieldEditor extends StatelessWidget {
  const StringEntryFieldEditor({
    super.key,
    required this.onSaved,
    required this.controller,
    required this.formFieldKey,
    required this.focusNode,
    required this.commonField,
    required this.fieldKey,
    required this.delegate,
    this.isProtected = false,
    this.isObscured = false,
    this.onToggleObscured,
    this.label,
  });

  /// Shown above the input; the trailing actions centre on both.
  final Widget? label;
  final Key formFieldKey;
  final FocusNode focusNode;
  final CommonField? commonField;
  final KdbxKey fieldKey;
  final TextEditingController? controller;
  final FormFieldSetter<String> onSaved;
  final FieldDelegate delegate;
  final bool isProtected;
  final bool isObscured;
  final VoidCallback? onToggleObscured;

  @override
  Widget build(BuildContext context) {
    final commonFields = Provider.of<CommonFields>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    final isMonospace =
        isProtected ||
        fieldKey == commonFields.password.key ||
        fieldKey.key.toLowerCase().contains('key') ||
        fieldKey.key.toLowerCase().contains('secret') ||
        fieldKey.key.toLowerCase().contains('token') ||
        fieldKey.key.toLowerCase().contains('pin');
    final isNotes = fieldKey == commonFields.notes.key;
    final isTitle = fieldKey == commonFields.title.key;
    final isMultiline =
        isNotes || _isMultilineField(fieldKey, controller?.text);
    final effectiveObscured = isObscured && !isMultiline;

    return Row(
      crossAxisAlignment: isMultiline
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ?label,
              TextFormField(
                key: formFieldKey,
                obscureText: effectiveObscured,
                maxLines: effectiveObscured ? 1 : (isMultiline ? null : 4),
                minLines: effectiveObscured
                    ? 1
                    : (isNotes ? 3 : (isMultiline ? 2 : 1)),
                textInputAction: isMultiline && !effectiveObscured
                    ? TextInputAction.newline
                    : TextInputAction.next,
                focusNode: focusNode,
                style:
                    (isTitle
                            ? theme.textTheme.titleLarge
                            : theme.textTheme.bodyLarge)
                        ?.copyWith(
                          fontFamily: isMonospace && !effectiveObscured
                              ? KeyNestTheme.monoFontFamily
                              : null,
                          fontWeight: isMonospace && !effectiveObscured
                              ? FontWeight.w500
                              : null,
                          color: KeyNestTokens.textPrimaryFor(isDark),
                          letterSpacing: effectiveObscured
                              ? 2.5
                              : (isMonospace ? 0.2 : null),
                        ),
                decoration: InputDecoration(
                  isDense: true,
                  filled: false,
                  fillColor: Colors.transparent,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 2),
                  hintText: loc.entryDetailsFieldHint(
                    (commonField?.displayName ?? fieldKey.key).toLowerCase(),
                  ),
                  hintStyle: theme.textTheme.bodyLarge?.copyWith(
                    color: KeyNestTokens.textTertiaryFor(isDark),
                  ),
                ),
                keyboardType: (isMultiline && !effectiveObscured)
                    ? TextInputType.multiline
                    : commonField?.keyboardType,
                autocorrect: !isProtected && (commonField?.autocorrect ?? true),
                enableSuggestions:
                    !isProtected && (commonField?.enableSuggestions ?? true),
                textCapitalization: isProtected
                    ? TextCapitalization.none
                    : (commonField?.textCapitalization ??
                          TextCapitalization.sentences),
                controller: controller,
                validator: (val) {
                  if (fieldKey == commonFields.title.key) {
                    if (val == null || val.trim().isEmpty) {
                      return loc.entryDetailsTitleRequired;
                    }
                  }
                  return null;
                },
                onSaved: onSaved,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        if (isProtected && !isMultiline && onToggleObscured != null)
          KeyNestRowAction(
            icon: effectiveObscured
                ? KeyNestSymbols.visibility
                : KeyNestSymbols.visibilityOff,
            tooltip: effectiveObscured
                ? loc.entryFieldActionRevealField
                : loc.entryDetailsHideField,
            onPressed: onToggleObscured,
          ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller!,
          builder: (context, value, child) {
            if (fieldKey == commonFields.password.key) {
              return KeyNestRowAction(
                icon: KeyNestSymbols.refresh,
                tooltip: loc.entryDetailsGeneratePasswordTooltip(
                  KeyNestPlatform.isMacOS ? 'Cmd+G' : 'Ctrl+G',
                ),
                onPressed: delegate.generatePassword,
              );
            }
            if (fieldKey == commonFields.url.key &&
                controller!.text.isNotEmpty) {
              return KeyNestRowAction(
                icon: KeyNestSymbols.openInNew,
                tooltip: loc.entryDetailsOpenUrlTooltip(
                  KeyNestPlatform.isMacOS ? 'Cmd+O' : 'Ctrl+O',
                ),
                onPressed: delegate.openUrl,
              );
            }
            return const SizedBox();
          },
        ),
      ],
    );
  }
}

class HighlightWidget extends StatefulWidget {
  const HighlightWidget({super.key, this.child, this.childOnHighlight});

  final Widget? child;
  final Widget? childOnHighlight;

  @override
  HighlightWidgetState createState() => HighlightWidgetState();
}

class HighlightWidgetState extends State<HighlightWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  Animation<Decoration>? _decorationAnimation;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _controller.addStatusListener(_animationStatusChanged);
  }

  void _animationStatusChanged(AnimationStatus status) {
    _logger.finer('Highlight animation status changed: $status');
    if (status == AnimationStatus.completed) {
      setState(() {
        _decorationAnimation = null;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _decorationAnimation == null
        ? widget.child!
        : Stack(
            clipBehavior: Clip.none,
            children: [
              widget.child!,
              Positioned.fill(
                child: FadeTransition(
                  opacity: _opacity,
                  child: DecoratedBoxTransition(
                    decoration: _decorationAnimation!,
                    child: Center(child: widget.childOnHighlight),
                  ),
                ),
              ),
            ],
          );
  }

  void triggerHighlight() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = BoxDecoration(color: KeyNestTokens.selection(isDark));
    final tween = DecorationTween(begin: fill, end: fill);
    setState(() {
      _decorationAnimation = CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ).drive(tween);
      _opacity = CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ).drive(Tween(begin: 1, end: 0));
      _controller.forward(from: 0);
    });
  }
}

class _EntryViewMode extends StatefulWidget {
  const _EntryViewMode({
    super.key,
    required this.entry,
    required this.commonFields,
  });

  final KdbxEntry entry;
  final CommonFields commonFields;

  @override
  State<_EntryViewMode> createState() => _EntryViewModeState();
}

class _EntryViewModeState extends State<_EntryViewMode> {
  final Set<String> _revealedFields = <String>{};

  bool _isFieldRevealed(String key) => _revealedFields.contains(key);

  void _toggleFieldReveal(String key) {
    setState(() {
      if (_revealedFields.contains(key)) {
        _revealedFields.remove(key);
      } else {
        _revealedFields.add(key);
      }
    });
  }

  static bool _isInternalMetadata(String key) {
    const hidden = {
      'Title',
      'UserName',
      'Email',
      'Password',
      'URL',
      'Notes',
      'RecordType',
      'ItemType',
      'KeyNest_ItemType',
      'KeyNest.ItemType',
      'ItemCategory',
      'IsDeleted',
      'CardColorHex',
      'CardFinish',
      'CardNetwork',
      'Cardholder',
      'OTPAuth',
      'otp',
      'totp',
      'TOTP Seed',
      'TOTP Settings',
      '2fa',
      'is_favorite',
      'IsFavorite',
    };
    return hidden.contains(key);
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final entry = widget.entry;
    final title = entry.label?.isNotEmpty == true
        ? entry.label!
        : loc.entryDetailsUntitled;
    final hasTotp = EntryTotpHelper.hasTotp(entry);
    final isOtpProtected = EntryTotpHelper.isTotpProtected(entry);
    final notesValue = entry.getString(KdbxKey('Notes'));
    final notes = notesValue?.getText() ?? '';
    final areNotesMasked =
        notesValue is ProtectedValue && !_isFieldRevealed('Notes');
    final tags = keyNestTagsOf(entry);

    final customFields = entry.stringEntries
        .where(
          (e) =>
              !_isInternalMetadata(e.key.key) &&
              !widget.commonFields.isCommon(e.key) &&
              e.value?.getText()?.isNotEmpty == true,
        )
        .toList();

    final credentials = <Widget>[
      ?_storedField(KdbxKeyCommon.USER_NAME, loc.commonUsername),
      ?_storedField(KdbxKey('Email'), loc.entryDetailsEmail),
      ?_storedField(
        KdbxKeyCommon.PASSWORD,
        loc.commonPassword,
        isPassword: true,
      ),
      if (hasTotp)
        KeyNestTotpTile(
          entry: entry,
          isMasked: isOtpProtected && !_isFieldRevealed('TOTP'),
          onToggleMask: isOtpProtected
              ? () => _toggleFieldReveal('TOTP')
              : null,
          isGrouped: true,
        ),
      ?_storedField(
        KdbxKeyCommon.URL,
        loc.fieldWebsite,
        actions: (url) => [
          KeyNestRowAction(
            icon: KeyNestSymbols.openInNew,
            tooltip: loc.entryDetailsOpenWebsite,
            onPressed: () => DialogUtils.openUrl(url),
          ),
        ],
      ),
    ];

    return KeyNestDetailBody(
      children: [
        KeyNestDetailHeader(
          entry: entry,
          title: title,
          kind: _kind(loc, entry),
          actions: _quickActions(entry),
        ),
        KeyNestFieldGroup(children: credentials),
        KeyNestCustomFieldsGroup(
          entry: entry,
          // Records consist of these fields, so they need no heading there.
          title: credentials.isEmpty ? null : loc.itemDetailMoreDetails,
          fields: customFields,
          isRevealed: (key) => _isFieldRevealed('custom_$key'),
          onToggle: (key) => _toggleFieldReveal('custom_$key'),
          masksByKind: false,
        ),
        if (notes.isNotEmpty)
          KeyNestFieldGroup(
            children: [
              KeyNestDetailField(
                label: loc.commonNotes,
                icon: KeyNestSymbols.notes,
                value: notes,
                maxLines: null,
                isMasked: areNotesMasked,
                onToggleMask: notesValue is ProtectedValue
                    ? () => _toggleFieldReveal('Notes')
                    : null,
              ),
            ],
          ),
        if (tags.isNotEmpty)
          KeyNestFieldGroup(children: [KeyNestTagsRow(tags: tags)]),
        KeyNestFieldGroup(
          title: loc.itemDetailAttachments,
          children: [
            for (final attachment in entry.binaryEntries)
              KeyNestAttachmentRow(
                name: attachment.key.key,
                onTap: () => showModalBottomSheet<void>(
                  context: context,
                  builder: (context) => AttachmentBottomSheet(
                    entry: entry,
                    attachment: attachment,
                  ),
                ),
              ),
          ],
        ),
        KeyNestDetailFooter(entry: entry),
      ],
    );
  }

  List<KeyNestQuickAction> _quickActions(KdbxEntry entry) {
    final loc = context.loc;
    String text(KdbxKey key) => entry.getString(key)?.getText()?.trim() ?? '';
    final password = entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
    final userName = text(KdbxKeyCommon.USER_NAME);
    final url = text(KdbxKeyCommon.URL);
    return [
      if (password.isNotEmpty)
        KeyNestQuickAction(
          icon: KeyNestSymbols.key,
          label: loc.entryDetailsCopyPassword,
          isPrimary: true,
          onPressed: () => SecurityService.copySensitive(
            context,
            password,
            label: loc.commonPassword,
          ),
        ),
      if (userName.isNotEmpty)
        KeyNestQuickAction(
          icon: KeyNestSymbols.person,
          label: loc.entryDetailsCopyUsername,
          onPressed: () => SecurityService.copyNonSensitive(
            context,
            userName,
            label: loc.commonUsername,
          ),
        ),
      if (url.isNotEmpty)
        KeyNestQuickAction(
          icon: KeyNestSymbols.arrowOutward,
          label: loc.entryDetailsOpenWebsite,
          onPressed: () => DialogUtils.openUrl(url),
        ),
    ];
  }

  static String _kind(AppLocalizations loc, KdbxEntry entry) {
    final category = KeyNestItemTypeHelper.getCategory(entry);
    return switch (KeyNestItemTypeHelper.getItemType(entry)) {
      KeyNestItemType.login =>
        category == 'General' || category == 'Login'
            ? loc.entryDetailsKindLogin
            : loc.entryDetailsKindLoginCategory(
                storedNameLabel(loc, category),
              ),
      _ => storedNameLabel(loc, category),
    };
  }

  /// A row for the field stored under [key], or null when it is empty.
  Widget? _storedField(
    KdbxKey key,
    String label, {
    bool isPassword = false,
    List<Widget> Function(String value)? actions,
  }) {
    final stored = widget.entry.getString(key);
    final value = stored?.getText() ?? '';
    if (value.isEmpty) {
      return null;
    }
    final isMaskable = isPassword || stored is ProtectedValue;
    return KeyNestDetailField(
      label: label,
      fieldKey: key.key,
      value: value,
      isSecret: isPassword,
      isMasked: isMaskable && !_isFieldRevealed(key.key),
      onToggleMask: isMaskable ? () => _toggleFieldReveal(key.key) : null,
      actions: actions?.call(value) ?? const [],
    );
  }
}
