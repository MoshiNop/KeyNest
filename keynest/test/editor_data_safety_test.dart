// ignore_for_file: implementation_imports
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/l10n-generated/app_localizations_en.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/screens/add_payment_card.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/screens/note_details.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_password_history_sheet.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/platform.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import 'util/test_util.dart';
import 'util/test_util.mocks.dart';

class _FakeAnalyticsEvents extends Mock implements AnalyticsEvents {}

class _FakeAnalytics extends Mock implements Analytics {
  @override
  final AnalyticsEvents events = _FakeAnalyticsEvents();
}

/// Each test here stands for a way in which an item, or something typed into
/// it, used to get lost.
void main() {
  final scope = KeyNestVaultScope.instance;
  late KdbxFile personal;
  late KdbxFile work;
  late MockKdbxBloc bloc;
  late List<KdbxFile> saved;

  setUpAll(() async => initializeDateFormatting('en', null));

  KdbxFile vault(String name) => KdbxFormat().create(
    Credentials(ProtectedValue.fromString('pass')),
    name,
  );

  KdbxEntry addEntry(
    KdbxGroup group,
    String title, [
    Map<String, String> fields = const {},
  ]) {
    final entry = KdbxEntry.create(group.file, group);
    group.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
    fields.forEach((k, v) => entry.setString(KdbxKey(k), PlainValue(v)));
    return entry;
  }

  List<String?> titles(KdbxFile file) => [
    for (final e in file.body.rootGroup.getAllEntries()) e.label,
  ];

  setUp(() {
    KeyNestPlatform.debugOverrideIsAndroid = false;
    KeyNestPlatform.debugOverrideIsIOS = false;
    scope
      ..setActiveTab(0)
      ..setSearchQuery('');
    personal = vault('Personal');
    work = vault('Work');
    saved = [];
    FileSourceUrl sourceOf(KdbxFile file) => FileSourceUrl(
      Uri.parse('https://example.com/${file.body.meta.databaseName.get()}'),
      uuid: file.body.meta.databaseName.get()!,
      databaseName: file.body.meta.databaseName.get()!,
    );
    bloc = MockKdbxBloc();
    when(bloc.openedFilesKdbx).thenReturn([personal, work]);
    when(bloc.openedFilesWithSources).thenReturn([
      MapEntry(sourceOf(personal), personal),
      MapEntry(sourceOf(work), work),
    ]);
    when(bloc.fileForKdbxFile(any)).thenAnswer((call) {
      final file = call.positionalArguments.first as KdbxFile;
      final source = sourceOf(file);
      return KdbxOpenedFile(
        fileSource: source,
        openedFile: OpenedFile.fromFileSource(source, source.databaseName),
        kdbxFile: file,
        kdbxFileContent: FileContent(Uint8List(0)),
      );
    });
    when(bloc.saveFile(any)).thenAnswer((call) async {
      saved.add(call.positionalArguments.first as KdbxFile);
      return FileContent(Uint8List(0));
    });
  });

  tearDown(() {
    KeyNestPlatform.debugOverrideIsAndroid = null;
    KeyNestPlatform.debugOverrideIsIOS = null;
    scope.setActiveTab(0);
  });

  Future<void> pump(WidgetTester tester, Widget home) async {
    await tester.binding.setSurfaceSize(const Size(1280, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KdbxBloc>.value(value: bloc),
          Provider<Analytics>.value(value: _FakeAnalytics()),
          Provider<AppData>.value(value: AppData()),
          Provider<KeyboardShortcutEvents>.value(
            value: KeyboardShortcutEvents(),
          ),
          Provider<CommonFields>.value(
            value: CommonFields(AppLocalizationsEn()),
          ),
          Provider<Env>.value(value: TestEnv(EnvSecretsFake(''))),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Opens [route] above an empty page and returns what it completes with.
  Future<Future<Object?>> open(WidgetTester tester, Route<Object?> route) async {
    await pump(tester, const Scaffold());
    final result = tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(route);
    await tester.pumpAndSettle();
    return result;
  }

  Future<void> pickWorkVault(WidgetTester tester) async {
    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Work').last);
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Confirm').last);
    await tester.pumpAndSettle();
  }

  group('Changing the vault of an existing item', () {
    testWidgets('keeps a card, in the new vault only', (tester) async {
      final card = addEntry(personal.body.rootGroup, 'Visa', {
        'ItemType': 'card',
        'Cardholder': 'Maya',
        'Password': '4111111111111111',
        'Expiry': '08/30',
        'CVV': '123',
      });
      final result = await open(
        tester,
        AddPaymentCardScreen.route(existingEntry: card),
      );
      await pickWorkVault(tester);
      await tester.tap(find.text('Save Card'));
      await tester.pumpAndSettle();

      expect(titles(work), ['Visa']);
      expect(titles(personal), isEmpty);
      // Work has to be written before the original disappears from Personal.
      expect(saved, [work, personal]);
      final moved = await result;
      expect(moved, isA<KdbxEntry>());
      expect((moved! as KdbxEntry).file, work);
    });

    testWidgets('keeps a note, in the new vault only', (tester) async {
      final note = addEntry(personal.body.rootGroup, 'Door code', {
        'ItemType': 'note',
        'Notes': '4711',
      });
      await open(tester, NoteDetailsScreen.route(entry: note, isEditing: true));
      await pickWorkVault(tester);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(titles(work), ['Door code']);
      expect(titles(personal), isEmpty);
      expect(saved, [work, personal]);
    });
  });

  group('Custom field names', () {
    const reserved = AddPaymentCardScreen.systemKeys;

    test('cannot overwrite what the item itself stores', () {
      for (final name in ['Password', 'password', 'CVV', 'notes']) {
        expect(
          KeyNestCustomFieldSheet.fieldNameProblem(name, reservedKeys: reserved),
          contains('used by the item itself'),
          reason: name,
        );
      }
    });

    test('cannot collide when a field is renamed', () {
      String? rename(String to) => KeyNestCustomFieldSheet.fieldNameProblem(
        to,
        currentName: 'Branch',
        existingKeys: ['Account manager'],
        reservedKeys: reserved,
      );
      expect(rename('account MANAGER'), contains('already exists'));
      expect(rename('Branch'), isNull);
      expect(rename('branch'), isNull);
      expect(rename('Hotline'), isNull);
    });
  });

  testWidgets('restoring a note brings back its text, not a password', (
    tester,
  ) async {
    final note = addEntry(personal.body.rootGroup, 'Door code', {
      'ItemType': 'note',
      'Notes': 'old text',
    });
    note.history.add(note.cloneInto(note.parent!, toHistoryEntry: true));
    note.setString(KdbxKey('Notes'), PlainValue('new text'));

    await pump(
      tester,
      Scaffold(body: KeyNestPasswordHistorySheet(entry: note, kdbxBloc: bloc)),
    );
    expect(find.text('Note History'), findsOneWidget);
    await tester.tap(find.text('Restore This Note'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Restore'));
    await tester.pumpAndSettle();

    expect(note.getString(KdbxKey('Notes'))?.getText(), 'old text');
    expect(note.getString(KdbxKeyCommon.PASSWORD), isNull);
  });

  test('nothing new is created inside of Trash', () {
    final trash = personal.createGroup(
      parent: personal.body.rootGroup,
      name: 'Trash',
    );
    final nested = personal.createGroup(parent: trash, name: 'Old');
    final bank = personal.createGroup(
      parent: personal.body.rootGroup,
      name: 'Bank',
    );
    final root = personal.body.rootGroup;
    expect(KeyNestItemTypeHelper.folderForNewItem(trash), root);
    expect(KeyNestItemTypeHelper.folderForNewItem(nested), root);
    expect(KeyNestItemTypeHelper.folderForNewItem(bank), bank);
  });

  testWidgets('cancelling asks first and puts the item back in its folder', (
    tester,
  ) async {
    final bank = personal.createGroup(
      parent: personal.body.rootGroup,
      name: 'Bank',
    );
    final entry = addEntry(personal.body.rootGroup, 'Mail', {
      'UserName': 'maya',
    });
    await open(tester, EntryDetailsScreen.route(entry: entry, isEditing: true));
    personal.move(entry, bank);
    entry.setString(KdbxKey('Extra'), PlainValue('typed'));

    await tester.tap(find.text('Cancel').first);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(entry.parent, bank, reason: 'nothing is undone before the answer');

    await tester.tap(find.text('Discard Changes').last);
    await tester.pumpAndSettle();
    expect(entry.parent, personal.body.rootGroup);
    expect(entry.getString(KdbxKey('Extra')), isNull);
  });

  testWidgets('desktop Back and Forward walk through the opened items', (
    tester,
  ) async {
    when(bloc.openedFilesKdbx).thenReturn([personal]);
    addEntry(personal.body.rootGroup, 'Alpha', {'UserName': 'first-user'});
    addEntry(personal.body.rootGroup, 'Beta', {'UserName': 'second-user'});
    await pump(tester, MainAppTabletScaffold());
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    await tester.pumpAndSettle();

    final detail = find.byType(EntryDetailsScreen);
    String? shown() => detail.evaluate().isEmpty
        ? null
        : tester.widget<EntryDetailsScreen>(detail).entry.label;
    Future<void> press(String tooltip) async {
      await tester.tap(find.byTooltip(tooltip));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('Alpha').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beta').first);
    await tester.pumpAndSettle();
    expect(shown(), 'Beta');

    await press('Back');
    expect(shown(), 'Alpha');
    await press('Forward');
    expect(shown(), 'Beta');
    await press('Back');
    await press('Back');
    expect(shown(), isNull);
    await press('Forward');
    expect(shown(), 'Alpha');
  });
}
