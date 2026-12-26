import 'package:flutter/material.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/savefile/save_file.dart';
import 'package:keynest/utils/loc.dart';
import 'package:provider/provider.dart';

class SaveFileAsDialogButton extends StatelessWidget {
  const SaveFileAsDialogButton({
    required this.file,
    this.child,
    this.onSave,
    this.includeLocal = false,
  });

  final KdbxOpenedFile file;
  final Widget? child;
  final OnSave? onSave;
  final bool includeLocal;

  void _showBottomModal(BuildContext context) {
    KeyNestBottomSheet.show<void>(
      context: context,
      builder: (context) => KeyNestBottomSheet(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
              child: Text(
                AppLocalizations.of(context).saveAs,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: _getItems(context),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _getItems(BuildContext context) {
    final cloudStorageBloc = context.watch<CloudStorageBloc>();
    final loc = AppLocalizations.of(context);
    return [
      if (includeLocal)
        SaveFileAs(
          title: loc.saveAs,
          file: file,
          onSave: (fileFuture) {
            Navigator.of(context).pop();
            onSave?.call(fileFuture);
          },
          icon: const Icon(KeyNestSymbols.storage, size: 22),
          subtitle: loc.saveAsEntryLocalFile,
        ),
      ...cloudStorageBloc.availableCloudStorage.map(
        (cs) => SaveFileAs(
          title: loc.saveAs,
          file: file,
          onSave: (saveFuture) {
            Navigator.of(context).pop();
            onSave?.call(saveFuture);
          },
          cs: cs,
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    if (child != null) {
      return TextButton(
        onPressed: () => _showBottomModal(context),
        child: child!,
      );
    }
    return IconButton(
      tooltip: context.loc.saveFileMoreOptions,
      icon: const Icon(KeyNestSymbols.moreVert),
      onPressed: () => _showBottomModal(context),
    );
  }
}
