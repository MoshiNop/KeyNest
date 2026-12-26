import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/utils/kdbx_snapshot.dart';

void main() {
  test('a snapshot holds the changes and leaves them unsaved', () async {
    final credentials = Credentials(ProtectedValue.fromString('pw'));
    final file = KdbxFormat().create(credentials, 'Vault');
    await file.save();
    expect(file.isDirty, isFalse);

    final entry = KdbxEntry.create(file, file.body.rootGroup);
    file.body.rootGroup.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue('New'));
    final dirty = file.dirtyObjects.toSet();
    expect(dirty, isNotEmpty);

    final snapshot = await takeKdbxSnapshot(file);
    expect(file.dirtyObjects, dirty);
    expect(entry.isDirty, isTrue);

    final copy = await KdbxFormat().read(snapshot, credentials);
    expect(
      copy.body.rootGroup.entries.single
          .getString(KdbxKeyCommon.TITLE)
          ?.getText(),
      'New',
    );
    // The lock of the file is free again.
    await file.save();
    expect(file.isDirty, isFalse);
  });
}
