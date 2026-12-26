import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_sheet_frame.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class KeyNestDestination {
  const KeyNestDestination({
    required this.file,
    required this.group,
  });

  final KdbxFile file;
  final KdbxGroup group;
}

class KeyNestDestinationPickerSheet extends StatefulWidget {
  const KeyNestDestinationPickerSheet({
    super.key,
    this.title,
    required this.initialFile,
    required this.initialGroup,
    this.isDialog = false,
  });

  final KdbxFile initialFile;
  final KdbxGroup initialGroup;

  /// Asks for the place to save to unless another title is given.
  final String? title;
  final bool isDialog;

  static Future<KeyNestDestination?> show(
    BuildContext context, {
    KdbxFile? initialFile,
    KdbxGroup? initialGroup,
    String? title,
  }) {
    final bloc = context.read<KdbxBloc>();
    final files = bloc.openedFilesKdbx;
    if (files.isEmpty) {
      return Future.value(null);
    }
    final targetFile = initialFile ?? files.first;
    final targetGroup = initialGroup ?? targetFile.body.rootGroup;

    if (KeyNestPlatform.isDesktopOrWeb) {
      return showDialog<KeyNestDestination>(
        context: context,
        builder: (ctx) => Dialog(
          clipBehavior: Clip.antiAlias,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480, maxHeight: 580),
            child: KeyNestDestinationPickerSheet(
              initialFile: targetFile,
              initialGroup: targetGroup,
              title: title,
              isDialog: true,
            ),
          ),
        ),
      );
    }

    return showModalBottomSheet<KeyNestDestination>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => KeyNestDestinationPickerSheet(
        initialFile: targetFile,
        initialGroup: targetGroup,
        title: title,
      ),
    );
  }

  @override
  State<KeyNestDestinationPickerSheet> createState() =>
      _KeyNestDestinationPickerSheetState();
}

class _KeyNestDestinationPickerSheetState
    extends State<KeyNestDestinationPickerSheet> {
  late KdbxFile _selectedFile;
  late KdbxGroup _selectedGroup;

  @override
  void initState() {
    super.initState();
    _selectedFile = widget.initialFile;
    _selectedGroup = widget.initialGroup;
  }

  void _onVaultChanged(KdbxFile file) {
    setState(() {
      _selectedFile = file;
      _selectedGroup = file.body.rootGroup;
    });
  }

  Future<void> _createNewFolder(BuildContext context, KdbxGroup parent) async {
    final kdbxBloc = context.read<KdbxBloc>();
    final loc = context.loc;
    final name = await SimplePromptDialog(
      title: loc.destinationPickerNewFolder,
      labelText: loc.destinationPickerFolderName,
    ).show(context);

    if (name != null && name.trim().isNotEmpty && mounted) {
      final newFolder = parent.file.createGroup(
        parent: parent,
        name: name.trim(),
      );
      await kdbxBloc.saveFile(_selectedFile);
      if (!mounted) {
        return;
      }
      setState(() {
        _selectedGroup = newFolder;
      });
    }
  }

  List<_FolderItem> _flattenFolders(KdbxGroup root, [int depth = 0]) {
    final items = <_FolderItem>[];
    if (!KeyNestItemTypeHelper.isTrashOrRecycleBin(root)) {
      items.add(_FolderItem(group: root, depth: depth));
      final sortedChildren = KeyNestItemTypeHelper.sortGroupsWithTrashLast(
        root.groups,
      );
      for (final child in sortedChildren) {
        if (!KeyNestItemTypeHelper.isTrashOrRecycleBin(child)) {
          items.addAll(_flattenFolders(child, depth + 1));
        }
      }
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    final folders = _flattenFolders(_selectedFile.body.rootGroup);

    Widget glyph(IconData icon, bool isSelected) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return Icon(
        icon,
        size: 21,
        color: isSelected
            ? KeyNestTokens.onSelection(isDark)
            : KeyNestTokens.textSecondaryFor(isDark),
      );
    }

    return KeyNestSheetFrame(
      title: widget.title ?? loc.destinationPickerTitle,
      subtitle: loc.destinationPickerSubtitle,
      isDialog: widget.isDialog,
      footer: FilledButton(
        onPressed: () => Navigator.of(context).pop(
          KeyNestDestination(file: _selectedFile, group: _selectedGroup),
        ),
        child: Text(loc.destinationPickerConfirm),
      ),
      children: [
        if (openedFiles.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: KeyNestSectionLabel(loc.commonVault),
          ),
          for (final file in openedFiles)
            KeyNestChoiceRow(
              leading: glyph(KeyNestSymbols.shield, file == _selectedFile),
              title: KeyNestVaultScope.cleanVaultName(kdbxBloc, file),
              isSelected: file == _selectedFile,
              onTap: () => _onVaultChanged(file),
            ),
          const SizedBox(height: 12),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: KeyNestSectionLabel(
            loc.commonFolder,
            trailing: TextButton.icon(
              icon: const Icon(KeyNestSymbols.createNewFolder, size: 18),
              label: Text(loc.destinationPickerNewFolder),
              onPressed: () => _createNewFolder(context, _selectedGroup),
            ),
          ),
        ),
        for (final item in folders)
          Padding(
            padding: EdgeInsets.only(
              left: (item.depth * 20.0).clamp(0.0, 80.0),
            ),
            child: KeyNestChoiceRow(
              leading: glyph(
                item.group.parent == null
                    ? KeyNestSymbols.folderSpecial
                    : KeyNestSymbols.folder,
                item.group == _selectedGroup,
              ),
              title: item.group.parent == null
                  ? loc.destinationPickerRootFolder
                  : (item.group.name.get() ?? loc.commonFolder),
              isSelected: item.group == _selectedGroup,
              onTap: () => setState(() => _selectedGroup = item.group),
            ),
          ),
      ],
    );
  }
}

class _FolderItem {
  _FolderItem({required this.group, required this.depth});
  final KdbxGroup group;
  final int depth;
}

/// A clear and explicit widget displayed at the top of entry creation/editing
/// screens showing exactly which vault and folder this item will be saved in.
class KeyNestDestinationTile extends StatelessWidget {
  const KeyNestDestinationTile({
    super.key,
    required this.file,
    required this.group,
    required this.onChangeDestination,
    this.margin = const EdgeInsets.only(bottom: 20),
    this.isGrouped = false,
  });

  final KdbxFile file;
  final KdbxGroup? group;
  final VoidCallback onChangeDestination;
  final EdgeInsetsGeometry margin;

  /// The tile is a row inside a [KeyNestFieldGroup] that draws the surface.
  final bool isGrouped;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();

    final vaultName = KeyNestVaultScope.cleanVaultName(kdbxBloc, file);
    final folderName = (group?.parent == null)
        ? loc.destinationPickerRootFolder
        : (group?.name.get() ?? loc.destinationPickerRootFolder);

    final row = KeyNestFieldRow(
      label: loc.destinationPickerSavedIn,
      icon: KeyNestSymbols.folder,
      value: Text(
        '$vaultName / $folderName',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      showCopyHint: false,
      onTap: onChangeDestination,
      actions: [
        TextButton(
          onPressed: onChangeDestination,
          child: Text(loc.destinationPickerChange),
        ),
      ],
    );
    return isGrouped ? row : KeyNestFieldGroup(margin: margin, children: [row]);
  }
}
