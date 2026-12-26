// ignore_for_file: implementation_imports
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:keynest/utils/kdbx_history.dart';

void main() {
  late KdbxFile file;
  late KdbxEntry entry;

  void setTitle(String title) =>
      entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
  List<String?> history() => [
    for (final h in entry.history) h.getString(KdbxKeyCommon.TITLE)?.getText(),
  ];

  setUp(() async {
    file = KdbxFormat().create(
      Credentials(ProtectedValue.fromString('pw')),
      'Vault',
    );
    entry = KdbxEntry.create(file, file.body.rootGroup);
    file.body.rootGroup.addEntry(entry);
    setTitle('one');
    await file.save();
    entry.history.clear();
  });

  test('a saved entry gets one revision per change', () async {
    expect(keepCurrentRevision(entry), isNull);
    setTitle('two');
    expect(history(), ['one']);

    // Not saved yet, so the package adds nothing by itself.
    expect(keepCurrentRevision(entry), isNotNull);
    setTitle('three');
    expect(history(), ['one', 'two']);
  });

  test('a snapshot taken before the change is not added twice', () {
    final before = entry.cloneInto(entry.parent!, toHistoryEntry: true);
    setTitle('two');
    expect(addRevision(entry, before), isNull);
    expect(history(), ['one']);
  });
}
