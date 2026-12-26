import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/utils/duplicate_detector.dart';

void main() {
  test('merging duplicates keeps secrets out of the notes', () {
    final file = KdbxFormat().create(
      Credentials(ProtectedValue.fromString('pw')),
      'Vault',
    );
    KdbxEntry entry(Map<String, StringValue> values) {
      final entry = KdbxEntry.create(file, file.body.rootGroup);
      file.body.rootGroup.addEntry(entry);
      values.forEach((k, v) => entry.setString(KdbxKey(k), v));
      return entry;
    }

    final primary = entry({
      'UserName': PlainValue('me'),
      'Password': ProtectedValue.fromString('secret-1'),
      'PIN': ProtectedValue.fromString('1111'),
      'Notes': PlainValue('first'),
    });
    final duplicate = entry({
      'UserName': PlainValue('other'),
      'Password': ProtectedValue.fromString('secret-2'),
      'PIN': ProtectedValue.fromString('2222'),
      'URL': PlainValue('https://example.com'),
      'Notes': ProtectedValue.fromString('second'),
    });
    mergeDuplicateStrings(primary, duplicate);

    String? text(String key) => primary.getString(KdbxKey(key))?.getText();
    expect(text('UserName'), 'me');
    expect(text('Password'), 'secret-1');
    expect(text('URL'), 'https://example.com');
    for (final (key, value) in [
      ('Password (duplicate)', 'secret-2'),
      ('PIN (duplicate)', '2222'),
    ]) {
      expect(text(key), value);
      expect(primary.getString(KdbxKey(key)), isA<ProtectedValue>());
    }
    expect(
      text('Notes'),
      'first\n\n[Merged Notes]:\nsecond\n\n'
      '[Merged Alternative Values from Duplicate]:\nUserName: other',
    );
    expect(primary.getString(KdbxKey('Notes')), isA<ProtectedValue>());
  });
}
