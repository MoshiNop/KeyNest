import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/screens/group_edit.dart';
import 'package:keynest/ui/screens/keynest_csv_import_screen.dart';
import 'package:keynest/ui/screens/keynest_vault_health_screen.dart';
import 'package:keynest/ui/widgets/icon_selector.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import 'util/test_util.mocks.dart';

void main() {
  late KdbxFile file;

  setUp(() {
    file = KdbxFormat().create(
      Credentials(ProtectedValue.fromString('pass')),
      'Vault',
    );
  });

  KdbxEntry add(KeyNestItemType type, String password) {
    final entry = KdbxEntry.create(file, file.body.rootGroup);
    file.body.rootGroup.addEntry(entry);
    entry.setString(KdbxKeyCommon.PASSWORD, PlainValue(password));
    KeyNestItemTypeHelper.setItemType(entry, type);
    return entry;
  }

  test('vault health counts an item with several findings once', () async {
    add(KeyNestItemType.login, '123456');
    add(KeyNestItemType.login, '123456');

    final report = await KeyNestVaultHealthScanner.scanVaultAsync(file);

    expect(report.totalIssues, 5);
    expect(report.itemsNeedingAttention, 2);
  });

  test('an authenticator entry is not a login without a password', () async {
    add(KeyNestItemType.twoFactor, '');

    final report = await KeyNestVaultHealthScanner.scanVaultAsync(file);

    expect(report.weakPasswords, isEmpty);
    expect(report.healthScore, 100);
  });

  testWidgets('choosing a parent folder moves nothing before saving', (
    tester,
  ) async {
    final root = file.body.rootGroup;
    final target = file.createGroup(parent: root, name: 'Target');
    final folder = file.createGroup(parent: root, name: 'Folder');
    final name = TextEditingController(text: 'Folder');
    addTearDown(name.dispose);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: SingleChildScrollView(
            child: GroupEdit(
              group: folder,
              parent: target,
              nameController: name,
              selectedIcon: SelectedIcon.fromObject(folder),
              onParentChanged: (_) {},
              onIconChanged: (_) {},
              onChanged: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.textContaining('Target  ›  Folder'), findsOneWidget);
    expect(folder.parent, root);
  });

  testWidgets('pressable elements work with the keyboard', (tester) async {
    var taps = 0;
    Widget app({required double scale}) => MaterialApp(
      home: Center(
        child: KeyNestPressScale(
          pressedScale: scale,
          onTap: () => taps++,
          child: const SizedBox(width: 80, height: 48),
        ),
      ),
    );
    await tester.pumpWidget(app(scale: 0.95));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(taps, 1);

    // Used to throw: the animation could not be assigned a second time.
    await tester.pumpWidget(app(scale: 0.9));
    expect(tester.takeException(), isNull);
  });

  testWidgets('quick CSV import says why it cannot import', (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final bloc = MockKdbxBloc();
    when(bloc.openedFilesKdbx).thenReturn([file]);
    when(bloc.openedFiles).thenReturn(OpenedKdbxFiles({}));
    when(bloc.openedFilesWithSources).thenReturn([]);
    final csv = 'Title,Foo,Foo\n${'A very long title ' * 9},1,2\n';
    await tester.pumpWidget(
      MaterialApp(
        home: Provider<KdbxBloc>.value(
          value: bloc,
          child: KeyNestCsvImportScreen(
            fileName: 'passwords.csv',
            csvText: csv,
            parsedRows: KeyNestImportExportService.parseCsv(csv),
            initialDestination: KeyNestDestination(
              file: file,
              group: file.body.rootGroup,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Mapping Conflict / Incomplete Mapping'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
