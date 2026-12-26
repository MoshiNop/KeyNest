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
import 'package:keynest/l10n-generated/app_localizations_en.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/screens/keynest_home_shell.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/screens/password_list.dart';
import 'package:keynest/ui/widgets/keynest_desktop_nav_rail.dart';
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

/// Tabs are kept alive and hidden ones no longer rebuild with the shell; these
/// tests make sure none of them shows an outdated list because of that.
void main() {
  final scope = KeyNestVaultScope.instance;
  late KdbxFile file;
  late MockKdbxBloc bloc;

  setUpAll(() async => initializeDateFormatting('en', null));

  void addEntry(String title, {bool isNote = false}) {
    final entry = KdbxEntry.create(file, file.body.rootGroup);
    file.body.rootGroup.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
    if (isNote) {
      entry.setString(KdbxKey('ItemType'), PlainValue('note'));
    }
  }

  setUp(() {
    KeyNestPlatform.debugOverrideIsAndroid = false;
    KeyNestPlatform.debugOverrideIsIOS = false;
    scope
      ..setActiveTab(0)
      ..setSearchQuery('');
    file = KdbxFormat().create(
      Credentials(ProtectedValue.fromString('pass')),
      'Vault',
    );
    final source = FileSourceUrl(
      Uri.parse('https://example.com/vault.kdbx'),
      uuid: 'tab-refresh',
      databaseName: 'Vault',
    );
    bloc = MockKdbxBloc();
    when(bloc.openedFilesKdbx).thenReturn([file]);
    when(bloc.openedFilesWithSources).thenReturn([MapEntry(source, file)]);
    when(bloc.fileForKdbxFile(any)).thenReturn(
      KdbxOpenedFile(
        fileSource: source,
        openedFile: OpenedFile.fromFileSource(source, 'Vault'),
        kdbxFile: file,
        kdbxFileContent: FileContent(Uint8List(0)),
      ),
    );
  });

  tearDown(() {
    KeyNestPlatform.debugOverrideIsAndroid = null;
    KeyNestPlatform.debugOverrideIsIOS = null;
    scope.setActiveTab(0);
  });

  /// Selects the vault, as folders are only listed for a selected one, and
  /// returns the name of its Trash.
  String trashOfSelectedVault() {
    scope.setSelectedVaultPathForTesting(
      KeyNestTab.secrets,
      bloc.fileForKdbxFile(file).fileSource.displayPath,
    );
    addTearDown(
      () => scope.setSelectedVaultPathForTesting(KeyNestTab.secrets, null),
    );
    return file.getRecycleBinOrCreate().name.get()!;
  }

  Future<void> pumpApp(
    WidgetTester tester, {
    Size size = const Size(1280, 800),
    Widget? home,
  }) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KdbxBloc>.value(value: bloc),
          Provider<Analytics>.value(value: _FakeAnalytics()),
          Provider<AppData>.value(value: AppData()),
          Provider<CommonFields>.value(
            value: CommonFields(AppLocalizationsEn()),
          ),
          Provider<Env>.value(value: TestEnv(EnvSecretsFake())),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home ?? MainAppTabletScaffold(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, int index) async {
    scope.setActiveTab(index);
    await tester.pumpAndSettle();
  }

  test('switching the active tab is not a content change', () {
    final revision = scope.contentRevision;
    scope.setActiveTab(3);
    expect(scope.contentRevision, revision);
    scope.notifyScopeChanged();
    expect(scope.contentRevision, revision + 1);
  });

  testWidgets('a note added while its tab is hidden is listed on return', (
    tester,
  ) async {
    addEntry('First note', isNote: true);
    await pumpApp(tester);
    await openTab(tester, 3);
    expect(find.text('First note'), findsOneWidget);

    await openTab(tester, 1);
    addEntry('Second note', isNote: true);
    await openTab(tester, 3);
    expect(find.text('Second note'), findsOneWidget);
  });

  testWidgets('secrets changed from another tab are listed on return', (
    tester,
  ) async {
    addEntry('Mail');
    await pumpApp(tester);
    expect(find.text('Mail'), findsOneWidget);

    await openTab(tester, 3);
    addEntry('Bank');
    scope.notifyScopeChanged();
    await tester.pumpAndSettle();
    await openTab(tester, 0);
    expect(find.text('Mail'), findsOneWidget);
    expect(find.text('Bank'), findsOneWidget);
  });

  testWidgets('an empty vault lists Trash in the sidebar only', (tester) async {
    final trash = trashOfSelectedVault();
    await pumpApp(tester);
    expect(find.text(trash), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(KeyNestDesktopNavRail),
        matching: find.text(trash),
      ),
      findsOneWidget,
    );
  });

  testWidgets('folders of a vault without items stay listed, Trash does not', (
    tester,
  ) async {
    final trash = trashOfSelectedVault();
    file.createGroup(parent: file.body.rootGroup, name: 'Work');
    await pumpApp(tester);
    final list = find.byType(PasswordList);
    expect(
      find.descendant(of: list, matching: find.text('Work')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: list, matching: find.text(trash)),
      findsNothing,
    );
  });

  testWidgets('Trash is in the list when the sidebar has no folders', (
    tester,
  ) async {
    final trash = trashOfSelectedVault();
    // Compact sidebar, then no sidebar.
    for (final width in [900.0, 600.0]) {
      await pumpApp(tester, size: Size(width, 800));
      expect(
        find.descendant(
          of: find.byType(PasswordList),
          matching: find.text(trash),
        ),
        findsOneWidget,
        reason: 'width $width',
      );
    }
  });

  testWidgets('resizing the window keeps the panes without rebuilding them', (
    tester,
  ) async {
    addEntry('Mail');
    await pumpApp(tester);
    final shell = tester.widget(find.byType(KeyNestHomeShell));
    for (final width in [1100.0, 900.0, 700.0, 1280.0]) {
      await tester.binding.setSurfaceSize(Size(width, 800));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Mail'), findsOneWidget);
    }
    expect(tester.widget(find.byType(KeyNestHomeShell)), same(shell));
  });

  testWidgets('a sliding tab keeps its page instead of building it again', (
    tester,
  ) async {
    KeyNestPlatform.debugOverrideIsAndroid = true;
    addEntry('Mail');
    await pumpApp(
      tester,
      size: const Size(390, 844),
      home: const Builder(builder: KeyNestHomeShell.phoneHomeShell),
    );
    Element page() => tester.element(
      find.byType(PasswordList, skipOffstage: false),
    );
    final before = page();

    scope.setActiveTab(3);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 80));
    expect(page(), same(before), reason: 'while sliding out');
    await tester.pumpAndSettle();
    expect(page(), same(before), reason: 'while hidden');

    scope.setActiveTab(0);
    await tester.pumpAndSettle();
    expect(page(), same(before), reason: 'after coming back');
    expect(find.text('Mail'), findsOneWidget);
  });
}
