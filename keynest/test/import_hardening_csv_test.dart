import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/utils/file_export_helper.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:mockito/mockito.dart';

import 'util/test_util.mocks.dart';

KdbxFile _createVault(String name) => KdbxFormat().create(
  Credentials.composite(ProtectedValue.fromString('MasterPass123!'), null),
  name,
);

MockKdbxBloc _createBloc(KdbxFile file) {
  final bloc = MockKdbxBloc();
  when(bloc.openedFilesKdbx).thenReturn([file]);
  when(bloc.openedFiles).thenReturn(OpenedKdbxFiles({}));
  when(
    bloc.createEntry(file: anyNamed('file'), group: anyNamed('group')),
  ).thenAnswer((invocation) {
    final f = invocation.namedArguments[#file] as KdbxFile? ?? file;
    final g =
        invocation.namedArguments[#group] as KdbxGroup? ?? f.body.rootGroup;
    final entry = KdbxEntry.create(f, g);
    g.addEntry(entry);
    return entry;
  });
  when(
    bloc.saveFile(any),
  ).thenAnswer((_) async => FileContent(Uint8List(0)));
  return bloc;
}

KdbxEntry _addEntry(
  KdbxFile file, {
  required String title,
  String user = '',
  String password = '',
  String url = '',
}) {
  final entry = KdbxEntry.create(file, file.body.rootGroup);
  file.body.rootGroup.addEntry(entry);
  entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
  entry.setString(KdbxKeyCommon.USER_NAME, PlainValue(user));
  entry.setString(KdbxKeyCommon.PASSWORD, ProtectedValue.fromString(password));
  entry.setString(KdbxKeyCommon.URL, PlainValue(url));
  return entry;
}

List<KdbxEntry> _entries(KdbxFile file) =>
    file.body.rootGroup.getAllEntries().toList();

String? _text(KdbxEntry entry, String key) =>
    entry.getString(KdbxKey(key))?.getText();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CSV parser', () {
    test('quoted fields keep commas, line breaks and escaped quotes', () {
      final rows = KeyNestImportExportService.parseCsv(
        'Title,Password,Notes\r\n'
        '"Bank, main","p""a,ss","line one\nline two"\r\n'
        'Plain,simple,\r\n',
      );
      expect(rows, [
        ['Title', 'Password', 'Notes'],
        ['Bank, main', 'p"a,ss', 'line one\nline two'],
        ['Plain', 'simple', ''],
      ]);
    });

    test('a leading byte order mark is not part of the first header', () {
      final rows = KeyNestImportExportService.parseCsv('\uFEFFTitle,Password\na,b\n');
      expect(rows.first.first, equals('Title'));
      expect(rows.first.first.length, equals(5));
    });

    test('blank lines are dropped and short / long rows are kept as they are', () {
      final rows = KeyNestImportExportService.parseCsv(
        'a,b,c\n\n   \n1\n1,2,3,4\r\r\n',
      );
      expect(rows, [
        ['a', 'b', 'c'],
        ['1'],
        ['1', '2', '3', '4'],
      ]);
    });

    test('semicolon and tab separated files are detected from the header', () {
      expect(
        KeyNestImportExportService.parseCsv(
          'Title;Username;Password\nShop;me;"a;b,c"\n',
        ),
        [
          ['Title', 'Username', 'Password'],
          ['Shop', 'me', 'a;b,c'],
        ],
      );
      expect(
        KeyNestImportExportService.parseCsv(
          'Title\tUsername\tPassword\nShop\tme\ta,b\n',
        ),
        [
          ['Title', 'Username', 'Password'],
          ['Shop', 'me', 'a,b'],
        ],
      );
    });

    test('a comma separated file with semicolons in values stays comma separated', () {
      final rows = KeyNestImportExportService.parseCsv(
        'Title,Username,Password\nShop,me,a;b;c;d\n',
      );
      expect(rows[1], ['Shop', 'me', 'a;b;c;d']);
    });

    test("Excel's sep= hint selects the delimiter and is not a data row", () {
      final rows = KeyNestImportExportService.parseCsv(
        'sep=|\nTitle|Password\nShop|a,b;c\n',
      );
      expect(rows, [
        ['Title', 'Password'],
        ['Shop', 'a,b;c'],
      ]);
    });

    test(
      'a stray quote inside an unquoted value does not swallow the following rows',
      () {
        final rows = KeyNestImportExportService.parseCsv(
          'Title,Password\n'
          'First,pa"ss\n'
          'Second,other\n',
        );
        expect(rows, [
          ['Title', 'Password'],
          ['First', 'pa"ss'],
          ['Second', 'other'],
        ]);
      },
    );

    test('an unterminated quoted value is rejected instead of mangling rows', () {
      expect(
        () => KeyNestImportExportService.parseCsv(
          'Title,Password\nFirst,"never closed\nSecond,other\n',
        ),
        throwsA(
          isA<FormatException>().having(
            (e) => e.message,
            'message',
            contains('line 2'),
          ),
        ),
      );
    });

    test('importCsvText reports a malformed file as a failed import', () async {
      final vault = _createVault('Vault');
      final result = await KeyNestImportExportService.importCsvText(
        kdbxBloc: _createBloc(vault),
        targetFile: vault,
        csvText: 'Title,Password\nFirst,"never closed\n',
      );
      expect(result.success, isFalse);
      expect(_entries(vault), isEmpty);
    });

    test('large files parse identically on the background isolate', () async {
      final buffer = StringBuffer('Title,Username,Password,Notes\n');
      for (int i = 0; i < 2000; i++) {
        buffer.write('Item $i,user$i,"p,$i","note\n$i"\n');
      }
      final text = buffer.toString();
      final rows = await KeyNestImportExportService.parseCsvAsync(text);
      expect(rows.length, equals(2001));
      expect(rows[2000], ['Item 1999', 'user1999', 'p,1999', 'note\n1999']);
      expect(rows, equals(KeyNestImportExportService.parseCsv(text)));
    });
  });

  group('Import text decoding', () {
    test('UTF-8 with BOM', () {
      final bytes = Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode('Tïtle')]);
      expect(KeyNestImportExportService.decodeImportText(bytes), equals('Tïtle'));
    });

    test('UTF-16 little and big endian with BOM', () {
      const text = 'Title,Pässword\n';
      final le = <int>[0xFF, 0xFE];
      final be = <int>[0xFE, 0xFF];
      for (final unit in text.codeUnits) {
        le
          ..add(unit & 0xFF)
          ..add(unit >> 8);
        be
          ..add(unit >> 8)
          ..add(unit & 0xFF);
      }
      expect(
        KeyNestImportExportService.decodeImportText(Uint8List.fromList(le)),
        equals(text),
      );
      expect(
        KeyNestImportExportService.decodeImportText(Uint8List.fromList(be)),
        equals(text),
      );
    });

    test('legacy Windows-1252 exports are decoded instead of failing', () {
      // "pässw€rd" in Windows-1252: not valid UTF-8.
      final bytes = Uint8List.fromList([
        0x70, 0xE4, 0x73, 0x73, 0x77, 0x80, 0x72, 0x64, //
      ]);
      expect(
        KeyNestImportExportService.decodeImportText(bytes),
        equals('pässw€rd'),
      );
    });
  });

  group('CSV import: values', () {
    test('passwords keep leading and trailing whitespace', () async {
      final vault = _createVault('Vault');
      final result = await KeyNestImportExportService.importCsvText(
        kdbxBloc: _createBloc(vault),
        targetFile: vault,
        csvText: 'Title,Username,Password\nSpacey,me," pass word  "\n',
      );
      expect(result.success, isTrue, reason: result.message);
      final entry = _entries(vault).single;
      expect(entry.getString(KdbxKeyCommon.PASSWORD), isA<ProtectedValue>());
      expect(_text(entry, 'Password'), equals(' pass word  '));
      expect(_text(entry, 'UserName'), equals('me'));
    });

    test('otpauth URIs and bare TOTP secrets are stored unmodified and protected', () async {
      const uri =
          'otpauth://totp/Example:alice@example.com?secret=JBSWY3DPEHPK3PXP&issuer=Example&digits=8&period=60';
      final vault = _createVault('Vault');
      final result = await KeyNestImportExportService.importCsvText(
        kdbxBloc: _createBloc(vault),
        targetFile: vault,
        csvText:
            'name,login_username,login_password,login_totp\n'
            'WithUri,alice,pw1,"$uri"\n'
            'WithSeed,bob,pw2,JBSW Y3DP EHPK 3PXP\n',
      );
      expect(result.success, isTrue, reason: result.message);
      final byTitle = {for (final e in _entries(vault)) _text(e, 'Title'): e};
      expect(_text(byTitle['WithUri']!, 'OTPAuth'), equals(uri));
      expect(
        byTitle['WithUri']!.getString(KdbxKey('OTPAuth')),
        isA<ProtectedValue>(),
      );
      expect(
        _text(byTitle['WithSeed']!, 'OTPAuth'),
        equals('JBSW Y3DP EHPK 3PXP'),
      );
    });

    test('JSON import keeps passwords verbatim', () async {
      final vault = _createVault('Vault');
      final result = await KeyNestImportExportService.importJsonText(
        kdbxBloc: _createBloc(vault),
        targetFile: vault,
        jsonText: jsonEncode({
          'items': [
            {'title': 'Spacey', 'username': 'me', 'password': ' pass word  '},
            {
              'name': 'Bitwarden item',
              'type': 1,
              'login': {'username': 'bw', 'password': '\tsecret '},
            },
          ],
        }),
      );
      expect(result.success, isTrue, reason: result.message);
      final byTitle = {for (final e in _entries(vault)) _text(e, 'Title'): e};
      expect(_text(byTitle['Spacey']!, 'Password'), equals(' pass word  '));
      expect(_text(byTitle['Bitwarden item']!, 'Password'), equals('\tsecret '));
    });
  });

  group('CSV import: duplicate handling', () {
    test(
      'skip only drops rows that carry the same secret; a changed password is imported',
      () async {
        final vault = _createVault('Vault');
        _addEntry(vault, title: 'Shop', user: 'me', password: 'old-password');
        final result = await KeyNestImportExportService.importCsvText(
          kdbxBloc: _createBloc(vault),
          targetFile: vault,
          csvText:
              'Title,Username,Password\n'
              'Shop,me,old-password\n'
              'Shop,me,new-password\n',
        );
        expect(result.success, isTrue, reason: result.message);
        expect(result.skippedCount, equals(1));
        expect(result.addedCount, equals(1));
        expect(
          _entries(vault).map((e) => _text(e, 'Password')).toSet(),
          equals({'old-password', 'new-password'}),
        );
      },
    );

    test('re-importing the same file with skip adds nothing', () async {
      const csv =
          'Title,Username,Password,URL\n'
          'Shop,me,pw1,https://shop.example.com\n'
          'Shop,me,pw2,https://other.example.com\n'
          'Mail,,pw3,\n';
      final vault = _createVault('Vault');
      final first = await KeyNestImportExportService.importCsvText(
        kdbxBloc: _createBloc(vault),
        targetFile: vault,
        csvText: csv,
      );
      expect(first.addedCount, equals(3));
      final second = await KeyNestImportExportService.importCsvText(
        kdbxBloc: _createBloc(vault),
        targetFile: vault,
        csvText: csv,
      );
      expect(second.addedCount, equals(0));
      expect(second.skippedCount, equals(3));
      expect(_entries(vault).length, equals(3));
    });

    test(
      'rows without title and URL are separate items, not duplicates of each other',
      () async {
        const csv =
            'Title,Username,Password\n'
            ',,wifi-password-1\n'
            ',,wifi-password-2\n'
            ',,wifi-password-3\n';
        for (final strategy in [
          KeyNestImportDuplicateStrategy.skip,
          KeyNestImportDuplicateStrategy.update,
        ]) {
          final vault = _createVault('Vault');
          final result = await KeyNestImportExportService.importCsvText(
            kdbxBloc: _createBloc(vault),
            targetFile: vault,
            csvText: csv,
            duplicateStrategy: strategy,
          );
          expect(result.success, isTrue, reason: result.message);
          expect(
            _entries(vault).map((e) => _text(e, 'Password')).toSet(),
            equals({'wifi-password-1', 'wifi-password-2', 'wifi-password-3'}),
            reason: 'strategy $strategy',
          );
        }
      },
    );

    test(
      'update never lets a later row of the same file overwrite an earlier one',
      () async {
        final vault = _createVault('Vault');
        final existing = _addEntry(
          vault,
          title: 'Shop',
          user: 'me',
          password: 'old',
        );
        final result = await KeyNestImportExportService.importCsvText(
          kdbxBloc: _createBloc(vault),
          targetFile: vault,
          csvText:
              'Title,Username,Password\n'
              'Shop,me,first\n'
              'Shop,me,second\n'
              'Shop,me,second\n',
          duplicateStrategy: KeyNestImportDuplicateStrategy.update,
        );
        expect(result.success, isTrue, reason: result.message);
        expect(result.updatedCount, equals(1));
        expect(result.addedCount, equals(1));
        expect(result.skippedCount, equals(1));
        expect(_text(existing, 'Password'), equals('first'));
        expect(existing.history.length, equals(1));
        expect(
          _entries(vault).map((e) => _text(e, 'Password')).toSet(),
          equals({'first', 'second'}),
        );
      },
    );

    test('entries in the Recycle Bin are never matched or updated', () async {
      final vault = _createVault('Vault');
      final trashed = _addEntry(
        vault,
        title: 'Shop',
        user: 'me',
        password: 'pw',
      );
      vault.deleteEntry(trashed);

      for (final strategy in [
        KeyNestImportDuplicateStrategy.skip,
        KeyNestImportDuplicateStrategy.update,
      ]) {
        final result = await KeyNestImportExportService.importJsonText(
          kdbxBloc: _createBloc(vault),
          targetFile: vault,
          jsonText: jsonEncode({
            'items': [
              {'title': 'Shop $strategy', 'username': 'me', 'password': 'pw'},
            ],
          }),
          duplicateStrategy: strategy,
        );
        expect(result.addedCount, equals(1), reason: 'strategy $strategy');
      }

      final csvResult = await KeyNestImportExportService.importCsvText(
        kdbxBloc: _createBloc(vault),
        targetFile: vault,
        csvText: 'Title,Username,Password\nShop,me,changed\n',
        duplicateStrategy: KeyNestImportDuplicateStrategy.update,
      );
      expect(csvResult.addedCount, equals(1));
      expect(csvResult.updatedCount, equals(0));
      expect(_text(trashed, 'Password'), equals('pw'));
      expect(trashed.history, isEmpty);
    });
  });

  group('Failed imports leave the vault as it was', () {
    test('CSV: created entries are removed and updated entries are restored', () async {
      final vault = _createVault('Vault');
      final existing = _addEntry(
        vault,
        title: 'Shop',
        user: 'me',
        password: 'original',
        url: 'https://shop.example.com',
      );
      existing.setString(KdbxKey('Notes'), PlainValue('keep me'));
      final modified = DateTime.utc(2023, 5, 6);
      existing.times.lastModificationTime.set(modified);

      final bloc = _createBloc(vault);
      when(bloc.saveFile(any)).thenThrow(StateError('disk full'));

      final result = await KeyNestImportExportService.importCsvText(
        kdbxBloc: bloc,
        targetFile: vault,
        csvText:
            'Title,Username,Password,Notes,Extra\n'
            'Shop,me,changed,replaced,custom-value\n'
            'Brand new,you,pw,,\n',
        duplicateStrategy: KeyNestImportDuplicateStrategy.update,
      );

      expect(result.success, isFalse);
      expect(_entries(vault), equals([existing]));
      expect(_text(existing, 'Password'), equals('original'));
      expect(_text(existing, 'Notes'), equals('keep me'));
      expect(existing.getString(KdbxKey('Extra')), isNull);
      expect(existing.history, isEmpty);
      expect(existing.times.lastModificationTime.get(), equals(modified));
    });

    test('JSON: created entries are removed and updated entries are restored', () async {
      final vault = _createVault('Vault');
      final existing = _addEntry(
        vault,
        title: 'Shop',
        user: 'me',
        password: 'original',
      );

      final bloc = _createBloc(vault);
      when(bloc.saveFile(any)).thenThrow(StateError('disk full'));

      final result = await KeyNestImportExportService.importJsonText(
        kdbxBloc: bloc,
        targetFile: vault,
        jsonText: jsonEncode({
          'items': [
            {
              'title': 'Shop',
              'username': 'me',
              'password': 'original',
              'notes': 'added by import',
            },
            {'title': 'Brand new', 'username': 'you', 'password': 'pw'},
          ],
        }),
        duplicateStrategy: KeyNestImportDuplicateStrategy.update,
      );

      expect(result.success, isFalse);
      expect(_entries(vault), equals([existing]));
      expect(existing.getString(KdbxKey('Notes')), isNull);
      expect(existing.history, isEmpty);
    });
  });

  group('CSV export', () {
    Future<String> exportCsv(KdbxFile vault) async {
      String? exported;
      FileExportHelper.overrideSaveOrDownload =
          ({
            required Uint8List bytes,
            required String filename,
            required String mimeType,
          }) async {
            exported = utf8.decode(bytes);
            return filename;
          };
      addTearDown(() => FileExportHelper.overrideSaveOrDownload = null);
      final result = await KeyNestImportExportService.exportCsv(file: vault);
      expect(result.success, isTrue, reason: result.message);
      return exported!;
    }

    test('secrets are written verbatim even when they look like formulas', () async {
      final vault = _createVault('Vault');
      final entry = _addEntry(
        vault,
        title: 'Formula secrets',
        user: 'me',
        password: '-leading-dash',
      );
      entry.setString(
        KdbxKey('OTPAuth'),
        ProtectedValue.fromString('+JBSWY3DPEHPK3PXP'),
      );
      final card = _addEntry(vault, title: 'Card', password: '');
      KeyNestItemTypeHelper.setItemType(card, KeyNestItemType.card);
      card.setString(
        KdbxKey('CardNumber'),
        ProtectedValue.fromString('-4111 1111'),
      );
      card.setString(KdbxKey('PIN'), ProtectedValue.fromString('=1+1'));
      card.setString(KdbxKey('CVV'), ProtectedValue.fromString('@12'));

      final rows = KeyNestImportExportService.parseCsv(await exportCsv(vault));
      final header = rows.first;
      String cell(String title, String name) => rows.firstWhere(
        (r) => r[header.indexOf('Title')] == title,
      )[header.indexOf(name)];

      expect(cell('Formula secrets', 'Password'), equals('-leading-dash'));
      expect(cell('Formula secrets', 'TOTP'), equals('+JBSWY3DPEHPK3PXP'));
      expect(cell('Card', 'CardNumber'), equals('-4111 1111'));
      expect(cell('Card', 'PIN'), equals('=1+1'));
      expect(cell('Card', 'CVV'), equals('@12'));
    });

    test('non-secret values that look like formulas stay guarded', () async {
      final vault = _createVault('Vault');
      _addEntry(
        vault,
        title: '=HYPERLINK("http://evil.example","x")',
        user: 'me',
        password: 'pw',
      );
      final rows = KeyNestImportExportService.parseCsv(await exportCsv(vault));
      expect(rows[1][rows.first.indexOf('Title')], startsWith("'="));
    });

    test('export followed by import restores every value exactly', () async {
      final source = _createVault('Source');
      final values = <String, List<String>>{
        // title: [username, password, url, notes]
        '=SUM(A1)': ['@handle', '=cmd|calc', 'https://a.example.com', '-note'],
        "'=already guarded": ["'@quoted", "'-pw", 'https://b.example.com', '+1'],
        'Plain "quoted", item': ['me', ' spaced ; pw ', '', 'two\nlines'],
        '+1 555 0100': ['-dash', '@at', 'https://c.example.com', "'plain"],
      };
      values.forEach((title, v) {
        final entry = _addEntry(
          source,
          title: title,
          user: v[0],
          password: v[1],
          url: v[2],
        );
        entry.setString(KdbxKey('Notes'), PlainValue(v[3]));
      });

      final csv = await exportCsv(source);

      final target = _createVault('Target');
      final result = await KeyNestImportExportService.importCsvText(
        kdbxBloc: _createBloc(target),
        targetFile: target,
        csvText: csv,
      );
      expect(result.success, isTrue, reason: result.message);
      expect(result.addedCount, equals(values.length));

      final imported = {
        for (final e in _entries(target))
          _text(e, 'Title')!: [
            _text(e, 'UserName') ?? '',
            _text(e, 'Password') ?? '',
            _text(e, 'URL') ?? '',
            _text(e, 'Notes') ?? '',
          ],
      };
      expect(imported, equals(values));
    });
  });
}
