import 'dart:typed_data';

import 'package:kdbx/kdbx.dart';

class _SnapshotTaken implements Exception {
  const _SnapshotTaken();
}

/// Encrypts [file] as it is in memory without treating it as saved.
///
/// `KdbxFile.save()` marks every object clean once it returns. For an open
/// vault that is wrong unless the bytes really were written to its storage:
/// unsaved changes would no longer be known as such.
Future<Uint8List> takeKdbxSnapshot(KdbxFile file) async {
  late final Uint8List snapshot;
  try {
    await file.saveTo<void>((bytes) async {
      snapshot = bytes;
      // The package only marks objects clean when this callback succeeds.
      throw const _SnapshotTaken();
    });
  } on _SnapshotTaken {
    // Expected.
  }
  return snapshot;
}
