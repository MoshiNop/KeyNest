// ignore_for_file: implementation_imports
import 'package:collection/collection.dart';
import 'package:kdbx/src/kdbx_entry.dart';

/// Keeps the current state of [entry] in its history before it is changed.
///
/// The kdbx package does that itself for the first change after a save. Adding
/// another copy then would store the same revision twice and push older ones
/// out of the limited history.
///
/// Returns the revision that was added, if any.
KdbxEntry? keepCurrentRevision(KdbxEntry entry) {
  if (!entry.isDirty) {
    return null;
  }
  return addRevision(
    entry,
    entry.cloneInto(
      entry.parent ?? entry.file.body.rootGroup,
      toHistoryEntry: true,
    ),
  );
}

/// Adds [revision] to the history of [entry] unless it is already the newest
/// one there. Returns it if it was added.
KdbxEntry? addRevision(KdbxEntry entry, KdbxEntry revision) {
  final newest = entry.history.lastOrNull;
  if (newest != null &&
      newest.times.lastModificationTime.get() ==
          revision.times.lastModificationTime.get() &&
      const MapEquality<KdbxKey, String?>().equals(
        _strings(newest),
        _strings(revision),
      )) {
    return null;
  }
  entry.history.add(revision);
  return revision;
}

Map<KdbxKey, String?> _strings(KdbxEntry entry) => {
  for (final e in entry.stringEntries) e.key: e.value?.getText(),
};
