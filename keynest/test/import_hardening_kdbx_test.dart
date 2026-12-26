// ignore_for_file: implementation_imports, invalid_use_of_visible_for_testing_member
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_deleted_object.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/utils/file_export_helper.dart';
import 'package:mockito/mockito.dart';

import 'util/test_util.dart';
import 'util/test_util.mocks.dart';

const _sourcePassword = 'SourcePass123!';
const _targetPassword = 'TargetPass123!';

KdbxFile _createVault(String name, String password) => KdbxFormat().create(
  Credentials.composite(ProtectedValue.fromString(password), null),
  name,
);

MockKdbxBloc _createBloc(KdbxFile file) {
  final bloc = DirectChangeKdbxBloc();
  when(bloc.kdbxFormat).thenReturn(KdbxFormat());
  when(bloc.openedFilesKdbx).thenReturn([file]);
  when(bloc.openedFiles).thenReturn(OpenedKdbxFiles({}));
  when(
    bloc.saveFile(any),
  ).thenAnswer((_) async => FileContent(Uint8List(0)));
  return bloc;
}

KdbxEntry _addEntry(
  KdbxFile file, {
  required String title,
  String user = '',
  String url = '',
  String password = 'pw',
  KdbxGroup? group,
}) {
  final parent = group ?? file.body.rootGroup;
  final entry = KdbxEntry.create(file, parent);
  parent.addEntry(entry);
  entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
  if (user.isNotEmpty) {
    entry.setString(KdbxKeyCommon.USER_NAME, PlainValue(user));
  }
  if (url.isNotEmpty) {
    entry.setString(KdbxKeyCommon.URL, PlainValue(url));
  }
  entry.setString(KdbxKeyCommon.PASSWORD, ProtectedValue.fromString(password));
  return entry;
}

List<KdbxEntry> _activeEntries(KdbxFile file) => file.body.rootGroup
    .getAllEntries()
    .where((e) => !e.isInRecycleBin())
    .toList();

Future<KdbxFile> _reopen(KdbxFile file, String password) async {
  final bytes = await file.save();
  return KdbxFormat().read(
    bytes,
    Credentials.composite(ProtectedValue.fromString(password), null),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('External KDBX import: UUID collisions with trash and tombstones', () {
    test(
      'a UUID that sits in the target Recycle Bin is imported under a fresh UUID',
      () async {
        final target = _createVault('Target', _targetPassword);
        final trashed = _addEntry(
          target,
          title: 'Old Bank',
          password: 'old-password',
        );
        final sharedUuid = trashed.uuid;
        target.deleteEntry(trashed);
        expect(trashed.isInRecycleBin(), isTrue);

        final source = _createVault('Source', _sourcePassword);
        // Same UUID as the trashed target entry, as happens when both vaults
        // descend from a common ancestor.
        final sourceEntry = trashed.cloneInto(source.body.rootGroup);
        sourceEntry.setString(KdbxKeyCommon.TITLE, PlainValue('Bank'));
        sourceEntry.setString(
          KdbxKeyCommon.USER_NAME,
          PlainValue('alice'),
        );
        expect(sourceEntry.uuid, equals(sharedUuid));

        final result = await KeyNestImportExportService.importKdbxBytes(
          kdbxBloc: _createBloc(target),
          targetFile: target,
          bytes: await source.save(),
          password: _sourcePassword,
        );
        expect(result.success, isTrue, reason: result.message);

        final all = target.body.rootGroup.getAllEntries().toList();
        expect(
          all.where((e) => e.uuid == sharedUuid).length,
          equals(1),
          reason: 'only the trashed entry may keep the shared UUID',
        );
        expect(all.map((e) => e.uuid).toSet().length, equals(all.length));

        final active = _activeEntries(target);
        expect(active.length, equals(1));
        expect(
          active.single.getString(KdbxKeyCommon.TITLE)?.getText(),
          equals('Bank'),
        );
        expect(active.single.uuid, isNot(equals(sharedUuid)));

        // The result must still be a readable database.
        final reopened = await _reopen(target, _targetPassword);
        expect(_activeEntries(reopened).length, equals(1));
      },
    );

    test(
      'a tombstoned UUID is imported under a fresh UUID so the next sync merge '
      'does not delete it again',
      () async {
        final target = _createVault('Target', _targetPassword);
        final source = _createVault('Source', _sourcePassword);
        final sourceEntry = _addEntry(
          source,
          title: 'Mail',
          user: 'bob',
          url: 'https://mail.example.com',
        );
        // The source entry is older than the deletion recorded in the target.
        sourceEntry.times.lastModificationTime.set(DateTime.utc(2020));
        target.body.deletedObjects.add(
          KdbxDeletedObject.create(
            target.ctx,
            sourceEntry.uuid,
            DateTime.utc(2024),
          ),
        );

        final result = await KeyNestImportExportService.importKdbxBytes(
          kdbxBloc: _createBloc(target),
          targetFile: target,
          bytes: await source.save(),
          password: _sourcePassword,
        );
        expect(result.success, isTrue, reason: result.message);

        final active = _activeEntries(target);
        expect(active.length, equals(1));
        final tombstoned = target.body.deletedObjects
            .map((d) => d.uuid)
            .toSet();
        expect(
          tombstoned.contains(active.single.uuid),
          isFalse,
          reason: 'an imported entry must not carry a UUID that is tombstoned',
        );
        expect(
          active.single.getString(KdbxKeyCommon.PASSWORD)?.getText(),
          equals('pw'),
        );
      },
    );

    test('a UUID that is unknown to the target is kept', () async {
      final target = _createVault('Target', _targetPassword);
      final source = _createVault('Source', _sourcePassword);
      final sourceEntry = _addEntry(source, title: 'Keep', user: 'u');

      final result = await KeyNestImportExportService.importKdbxBytes(
        kdbxBloc: _createBloc(target),
        targetFile: target,
        bytes: await source.save(),
        password: _sourcePassword,
      );
      expect(result.success, isTrue, reason: result.message);
      expect(_activeEntries(target).single.uuid, equals(sourceEntry.uuid));
    });
  });

  group('External KDBX import: attachments', () {
    final attachment = Uint8List.fromList(List.generate(64, (i) => i));

    test('a new entry stores its attachment exactly once', () async {
      final target = _createVault('Target', _targetPassword);
      final source = _createVault('Source', _sourcePassword);
      _addEntry(source, title: 'Doc', user: 'u').createBinary(
        isProtected: false,
        name: 'scan.bin',
        bytes: attachment,
      );

      final result = await KeyNestImportExportService.importKdbxBytes(
        kdbxBloc: _createBloc(target),
        targetFile: target,
        bytes: await source.save(),
        password: _sourcePassword,
      );
      expect(result.success, isTrue, reason: result.message);
      expect(target.ctx.binariesIterable.length, equals(1));

      final reopened = await _reopen(target, _targetPassword);
      expect(reopened.ctx.binariesIterable.length, equals(1));
      final entry = _activeEntries(reopened).single;
      expect(entry.binaryEntries.single.value.value, equals(attachment));
    });

    for (final sourceIsNewer in [true, false]) {
      test(
        'merging into an existing entry stores the attachment exactly once '
        '(source ${sourceIsNewer ? 'newer' : 'older'})',
        () async {
          final target = _createVault('Target', _targetPassword);
          final existing = _addEntry(
            target,
            title: 'Portal',
            user: 'carol',
            url: 'https://portal.example.com',
            password: 'target-password',
          );
          existing.times.lastModificationTime.set(DateTime.utc(2022));

          final source = _createVault('Source', _sourcePassword);
          final sourceEntry = _addEntry(
            source,
            title: 'Portal',
            user: 'carol',
            url: 'https://portal.example.com',
            password: 'source-password',
          );
          sourceEntry.createBinary(
            isProtected: false,
            name: 'contract.bin',
            bytes: attachment,
          );
          sourceEntry.times.lastModificationTime.set(
            sourceIsNewer ? DateTime.utc(2024) : DateTime.utc(2020),
          );

          final result = await KeyNestImportExportService.importKdbxBytes(
            kdbxBloc: _createBloc(target),
            targetFile: target,
            bytes: await source.save(),
            password: _sourcePassword,
          );
          expect(result.success, isTrue, reason: result.message);

          expect(_activeEntries(target).length, equals(1));
          expect(existing.binaryEntries.length, equals(1));
          expect(
            target.ctx.binariesIterable.length,
            equals(1),
            reason: 'the attachment must not be stored more than once',
          );

          final reopened = await _reopen(target, _targetPassword);
          expect(reopened.ctx.binariesIterable.length, equals(1));
          expect(
            _activeEntries(
              reopened,
            ).single.binaryEntries.single.value.value,
            equals(attachment),
          );
        },
      );
    }

    test(
      'attachments of trashed source entries are not carried into the target',
      () async {
        final target = _createVault('Target', _targetPassword);
        final source = _createVault('Source', _sourcePassword);
        _addEntry(source, title: 'Live', user: 'u');
        final trashed = _addEntry(source, title: 'Gone', user: 'x');
        trashed.createBinary(
          isProtected: false,
          name: 'secret.bin',
          bytes: attachment,
        );
        source.deleteEntry(trashed);

        final result = await KeyNestImportExportService.importKdbxBytes(
          kdbxBloc: _createBloc(target),
          targetFile: target,
          bytes: await source.save(),
          password: _sourcePassword,
        );
        expect(result.success, isTrue, reason: result.message);
        expect(_activeEntries(target).length, equals(1));
        expect(target.ctx.binariesIterable, isEmpty);
      },
    );
  });

  group('Entries with history', () {
    KdbxEntry addEntryWithHistory(KdbxFile file) {
      final entry = _addEntry(
        file,
        title: 'Versioned',
        user: 'dave',
        password: 'first',
      );
      for (final next in ['second', 'third']) {
        entry.history.add(
          entry.cloneInto(file.body.rootGroup, toHistoryEntry: true),
        );
        entry.setString(
          KdbxKeyCommon.PASSWORD,
          ProtectedValue.fromString(next),
        );
      }
      return entry;
    }

    test(
      'importing an entry with history yields one entry, not one per revision',
      () async {
        final target = _createVault('Target', _targetPassword);
        final source = _createVault('Source', _sourcePassword);
        final sourceEntry = addEntryWithHistory(source);

        final result = await KeyNestImportExportService.importKdbxBytes(
          kdbxBloc: _createBloc(target),
          targetFile: target,
          bytes: await source.save(),
          password: _sourcePassword,
        );
        expect(result.success, isTrue, reason: result.message);

        final reopened = await _reopen(target, _targetPassword);
        final entries = reopened.body.rootGroup.getAllEntries().toList();
        expect(entries.length, equals(1));
        expect(entries.single.uuid, equals(sourceEntry.uuid));
        expect(
          entries.single.getString(KdbxKeyCommon.PASSWORD)?.getText(),
          equals('third'),
        );
        expect(
          entries.single.history
              .map((h) => h.getString(KdbxKeyCommon.PASSWORD)?.getText())
              .toList(),
          equals(['first', 'second']),
        );
      },
    );

    test(
      'exporting an entry with history to KDBX keeps the source untouched and '
      'yields one entry',
      () async {
        final vault = _createVault('Vault', _targetPassword);
        final entry = addEntryWithHistory(vault);

        Uint8List? exported;
        FileExportHelper.overrideSaveOrDownload =
            ({
              required Uint8List bytes,
              required String filename,
              required String mimeType,
            }) async {
              exported = bytes;
              return filename;
            };
        addTearDown(() => FileExportHelper.overrideSaveOrDownload = null);

        final result = await KeyNestImportExportService.exportKdbx(
          kdbxBloc: _createBloc(vault),
          file: vault,
          newMasterPassword: 'ExportPass123!',
        );
        expect(result.success, isTrue, reason: result.message);

        // The live vault keeps its history.
        expect(entry.history.length, equals(2));
        expect(vault.body.rootGroup.getAllEntries().length, equals(1));

        final exportFile = await KdbxFormat().read(
          exported!,
          Credentials.composite(
            ProtectedValue.fromString('ExportPass123!'),
            null,
          ),
        );
        final entries = exportFile.body.rootGroup.getAllEntries().toList();
        expect(entries.length, equals(1));
        expect(entries.single.history.length, equals(2));
      },
    );
  });

  test(
    'a merge failure is not reported as a wrong password',
    () async {
      final target = _createVault('Target', _targetPassword);
      final source = _createVault('Source', _sourcePassword);
      _addEntry(source, title: 'Entry', user: 'u');

      final bloc = _createBloc(target);
      when(bloc.saveFile(any)).thenThrow(StateError('disk full'));

      final failedSave = await KeyNestImportExportService.importKdbxBytes(
        kdbxBloc: bloc,
        targetFile: target,
        bytes: await source.save(),
        password: _sourcePassword,
      );
      expect(failedSave.success, isFalse);
      expect(failedSave.message, isNot(contains('Incorrect password')));
      expect(failedSave.message, contains('disk full'));

      final wrongPassword = await KeyNestImportExportService.importKdbxBytes(
        kdbxBloc: _createBloc(target),
        targetFile: target,
        bytes: await source.save(),
        password: 'not-the-password',
      );
      expect(wrongPassword.success, isFalse);
      expect(wrongPassword.message, contains('Incorrect password'));
    },
  );
}
