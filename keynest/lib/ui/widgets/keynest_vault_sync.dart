import 'package:flutter/material.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/loc.dart';
import 'package:logging/logging.dart';

final _logger = Logger('keynest.vault_sync');

/// Synchronizes [files], or all open vaults, with their storage and tells the
/// user what came of it. One vault failing does not keep back the others.
Future<void> keyNestSyncOpenVaults(
  BuildContext context,
  KdbxBloc kdbxBloc, {
  List<KdbxOpenedFile>? files,
}) async {
  final loc = context.loc;
  final messenger = ScaffoldMessenger.of(context);
  final synced = <String>[];
  final failed = <String>[];
  for (final file in files ?? kdbxBloc.openedFiles.values.toList()) {
    final name = KeyNestVaultScope.cleanVaultName(kdbxBloc, file.kdbxFile);
    try {
      await kdbxBloc.syncWithStorage(file);
      synced.add(name);
    } catch (e, stackTrace) {
      _logger.warning('Could not sync a vault', e, stackTrace);
      failed.add('$name: $e');
    }
  }
  messenger
    ..clearSnackBars()
    ..showSnackBar(
      keyNestStatusSnackBar(
        [
          if (synced.isNotEmpty) loc.vaultSyncUpToDate(synced.join(', ')),
          if (failed.isNotEmpty) loc.vaultSyncFailed(failed.join(', ')),
        ].join('\n'),
        isError: failed.isNotEmpty,
        duration: Duration(seconds: failed.isEmpty ? 3 : 6),
      ),
    );
}
