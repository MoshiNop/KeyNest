import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/screens/add_payment_card.dart';
import 'package:keynest/ui/screens/add_record_catalog.dart';
import 'package:keynest/ui/screens/add_two_factor_screen.dart';
import 'package:keynest/ui/screens/card_details.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/screens/group_edit.dart';
import 'package:keynest/ui/screens/keynest_csv_import_screen.dart';
import 'package:keynest/ui/screens/keynest_data_screens.dart';
import 'package:keynest/ui/screens/keynest_duplicates_screen.dart';
import 'package:keynest/ui/screens/keynest_home_shell.dart';
import 'package:keynest/ui/screens/keynest_import_export.dart';
import 'package:keynest/ui/screens/keynest_merge_vaults_screen.dart';
import 'package:keynest/ui/screens/keynest_vault_health_screen.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/screens/master_password_change.dart';
import 'package:keynest/ui/screens/note_details.dart';
import 'package:keynest/ui/screens/onboarding/onboarding.dart';
import 'package:keynest/ui/screens/password_generator.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/ui/widgets/keynest_add_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_category_picker.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_password_history_sheet.dart';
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

/// Every screen in every language on a small phone with the text twice as large,
/// the most Android offers. Text may wrap or be shortened, but nothing may overflow.
void main() {
  late KdbxFile vault;
  late KdbxFile second;
  late KdbxEntry login;
  late KdbxEntry card;
  late KdbxEntry note;
  late MockKdbxBloc bloc;

  setUpAll(() async => initializeDateFormatting('en', null));

  KdbxFile create(String name) => KdbxFormat().create(
    Credentials(ProtectedValue.fromString('pass')),
    name,
  );
  KdbxEntry add(KdbxGroup group, String title, Map<String, String> fields) {
    final entry = KdbxEntry.create(group.file, group);
    group.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
    fields.forEach((k, v) => entry.setString(KdbxKey(k), PlainValue(v)));
    return entry;
  }

  setUp(() {
    KeyNestPlatform.debugOverrideIsAndroid = true;
    vault = create('Personal passwords');
    second = create('Work');
    final root = vault.body.rootGroup;
    final folder = vault.createGroup(parent: root, name: 'Online shopping');
    login = add(root, 'A shop with quite a long name', {
      'UserName': 'firstname.lastname@example.com',
      'Password': 'password',
      'URL': 'https://shop.example.com/account/login',
      'OTPAuth': 'otpauth://totp/x?secret=JBSWY3DPEHPK3PXP',
      'Notes': 'Some notes about this account',
      'Security question': 'First pet',
    });
    add(folder, 'A shop with quite a long name', {
      'UserName': 'firstname.lastname@example.com',
      'Password': 'password',
    });
    card = add(root, 'Travel card', {
      'ItemType': 'card',
      'Cardholder': 'Firstname Lastname',
      'Password': '4111111111111111',
      'Expiry': '08/30',
      'CVV': '123',
      'PIN': '1234',
    });
    note = add(root, 'Door code', {'ItemType': 'note', 'Notes': '4711'});
    vault.deleteEntry(add(root, 'Deleted item', {}));

    FileSourceUrl sourceOf(KdbxFile file) {
      final name = file.body.meta.databaseName.get()!;
      return FileSourceUrl(
        Uri.parse('https://example.com/a/longer/path/$name.kdbx'),
        uuid: name,
        databaseName: name,
      );
    }

    KdbxOpenedFile opened(KdbxFile file) {
      final source = sourceOf(file);
      return KdbxOpenedFile(
        fileSource: source,
        openedFile: OpenedFile.fromFileSource(source, source.databaseName),
        kdbxFile: file,
        kdbxFileContent: FileContent(Uint8List(0)),
      );
    }

    bloc = MockKdbxBloc();
    final files = OpenedKdbxFiles({
      for (final f in [vault, second]) sourceOf(f): opened(f),
    });
    when(bloc.openedFiles).thenReturn(files);
    when(bloc.openedFilesKdbx).thenReturn([vault, second]);
    when(bloc.openedFilesWithSources).thenReturn([
      for (final f in [vault, second]) MapEntry(sourceOf(f), f),
    ]);
    when(bloc.fileForKdbxFile(any)).thenAnswer(
      (call) => opened(call.positionalArguments.first as KdbxFile),
    );
  });

  tearDown(() => KeyNestPlatform.debugOverrideIsAndroid = null);

  final screens = <String, FutureOr<void> Function(BuildContext context)>{
    'home': (c) => Navigator.push(
      c,
      MaterialPageRoute<void>(builder: (_) => const KeyNestHomeShell()),
    ),
    'login': (c) => Navigator.push(c, EntryDetailsScreen.route(entry: login)),
    'login editing': (c) => Navigator.push(
      c,
      MaterialPageRoute<void>(
        builder: (_) => EntryDetailsScreen(entry: login, isEditing: true),
      ),
    ),
    'card': (c) => Navigator.push(c, CardDetailsScreen.route(entry: card)),
    'card editing': (c) =>
        Navigator.push(c, AddPaymentCardScreen.route(existingEntry: card)),
    'note': (c) => Navigator.push(c, NoteDetailsScreen.route(entry: note)),
    'note editing': (c) => Navigator.push(
      c,
      NoteDetailsScreen.route(entry: note, isEditing: true),
    ),
    'add record': (c) => Navigator.push(c, AddRecordCatalogScreen.route()),
    'add 2FA': (c) => Navigator.push(
      c,
      MaterialPageRoute<void>(builder: (_) => const AddTwoFactorScreen()),
    ),
    'vault manager': (c) =>
        Navigator.push(c, KeyNestVaultManagerScreen.route()),
    'group': (c) =>
        Navigator.push(c, GroupEditScreen.route(vault.body.rootGroup)),
    'categories': (c) =>
        Navigator.push(c, KeyNestManageCategoriesScreen.route()),
    'category': (c) => Navigator.push(
      c,
      KeyNestCategoryDetailScreen.route(
        category: const KeyNestCategoryItem(
          name: 'Shopping',
          icon: Icons.shopping_cart,
        ),
        file: vault,
      ),
    ),
    'trash': (c) => Navigator.push(c, KeyNestRecentlyDeletedScreen.route()),
    'archive': (c) => Navigator.push(c, KeyNestArchivedScreen.route()),
    'receive': KeyNestReceiveItemSheet.show,
    'duplicates': (c) => Navigator.push(c, KeyNestDuplicatesScreen.route()),
    'health': (c) => Navigator.push(c, KeyNestVaultHealthScreen.route()),
    'import and export': (c) =>
        Navigator.push(c, KeyNestImportExportScreen.route()),
    'csv import': (c) => Navigator.push(
      c,
      KeyNestCsvImportScreen.route(
        fileName: 'passwords-from-another-app.csv',
        csvText: 'title,username,password,url\na,b,c,https://example.com',
        parsedRows: const [
          ['title', 'username', 'password', 'url'],
          ['a', 'b', 'c', 'https://example.com'],
        ],
        initialDestination: KeyNestDestination(
          file: vault,
          group: vault.body.rootGroup,
        ),
      ),
    ),
    'merge': (c) => Navigator.push(c, KeyNestMergeVaultsScreen.route()),
    'master password': (c) => Navigator.push(
      c,
      MasterPasswordChangeScreen.route(
        fileSource: bloc.fileForKdbxFile(vault).fileSource,
      ),
    ),
    'generator': (c) => Navigator.push(
      c,
      PasswordGeneratorScreen.route(finishButton: FinishButtonStyle.done),
    ),
    'onboarding': (c) => Navigator.push(
      c,
      MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
    ),
    'add field': KeyNestAddFieldSheet.show,
    'custom field': KeyNestCustomFieldSheet.promptAddField,
    'password history': (c) =>
        KeyNestPasswordHistorySheet.show(c, login, kdbxBloc: bloc),
  };

  // The long page also lays out what is below the fold.
  final sizes = [
    (const Locale('en'), 740.0),
    for (final locale in AppLocalizations.supportedLocales) (locale, 4000.0),
  ];
  for (final MapEntry(key: name, value: open) in screens.entries) {
    for (final (locale, height) in sizes) {
      testWidgets('$name, $locale, ${height.round()} high', (tester) async {
        tester.view
          ..devicePixelRatio = 1
          ..physicalSize = Size(360, height);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<KdbxBloc>.value(value: bloc),
              Provider<OpenedKdbxFiles>.value(value: bloc.openedFiles),
              Provider<Analytics>.value(value: _FakeAnalytics()),
              Provider<AppData>.value(value: AppData()),
              Provider<KeyboardShortcutEvents>.value(
                value: KeyboardShortcutEvents(),
              ),
              Provider<CommonFields>.value(
                value: CommonFields(lookupAppLocalizations(locale)),
              ),
              Provider<Env>.value(value: TestEnv(EnvSecretsFake(''))),
            ],
            child: MaterialApp(
              theme: keyNestLightTheme,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(2)),
                child: child!,
              ),
              locale: locale,
              home: const Scaffold(),
            ),
          ),
        );
        // Collected here, because the default only names the first problem.
        final problems = <String>[];
        final onError = FlutterError.onError;
        FlutterError.onError = (details) => problems.add('$details');
        unawaited(
          Future.sync(() => open(tester.element(find.byType(Scaffold)))),
        );
        // No pumpAndSettle: a loader never settles.
        for (var i = 0; i < 12; i++) {
          await tester.pump(const Duration(milliseconds: 150));
        }
        FlutterError.onError = onError;
        expect(problems.join('\n'), isEmpty);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 5));
      });
    }
  }
}
