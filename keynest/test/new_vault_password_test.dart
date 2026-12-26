import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/l10n-generated/app_localizations_en.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/screens/create_file.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/widgets/keynest_export_options_sheet.dart';
import 'package:keynest/ui/widgets/password_input_field.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/platform.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import 'util/test_util.mocks.dart';

class _QuickUnlock extends Mock implements QuickUnlockStorage {
  @override
  Future<bool> supportsBiometricKeyStore({bool force = false}) async => false;
}

class _CloudStorage extends Mock implements CloudStorageBloc {
  @override
  Set<Never> get availableCloudStorage => const {};
}

void main() {
  final loc = AppLocalizationsEn();
  final tooShort = find.text(loc.masterPasswordTooShort);

  Future<void> pump(WidgetTester tester, Widget home) async {
    KeyNestPlatform.debugOverrideIsAndroid = true;
    addTearDown(() => KeyNestPlatform.debugOverrideIsAndroid = null);
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(500, 3000);
    addTearDown(tester.view.reset);
    final kdbxBloc = MockKdbxBloc();
    when(kdbxBloc.quickUnlockStorage).thenReturn(_QuickUnlock());
    when(kdbxBloc.openedFiles).thenReturn(OpenedKdbxFiles({}));
    when(kdbxBloc.openedFilesKdbx).thenReturn([]);
    when(kdbxBloc.openedFilesWithSources).thenReturn([]);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KdbxBloc>.value(value: kdbxBloc),
          Provider<OpenedKdbxFiles>.value(value: kdbxBloc.openedFiles),
          Provider<AppData>.value(value: AppData()),
          ListenableProvider<CloudStorageBloc>.value(value: _CloudStorage()),
        ],
        child: MaterialApp(
          theme: keyNestLightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> submitWith(
    WidgetTester tester,
    String password,
    String button,
  ) async {
    // The second field stays different, so nothing is ever created.
    await tester.enterText(find.byType(PasswordInputField).first, password);
    await tester.enterText(find.byType(PasswordInputField).at(1), 'different');
    await tester.tap(find.text(button).last);
    await tester.pumpAndSettle();
  }

  test('the text names the required length', () {
    for (final locale in AppLocalizations.supportedLocales) {
      expect(
        lookupAppLocalizations(locale).masterPasswordTooShort,
        contains('${AppConstants.minMasterPasswordLength}'),
      );
    }
  });

  testWidgets('the first vault needs 8 characters', (tester) async {
    await pump(tester, const CreateFile());
    await submitWith(tester, '1234567', loc.createDatabaseAction);
    expect(tooShort, findsOneWidget);
    await submitWith(tester, '12345678', loc.createDatabaseAction);
    expect(tooShort, findsNothing);
    expect(find.text(loc.createFilePasswordMismatch), findsOneWidget);
  });

  testWidgets('a vault from the vault manager needs 8 characters', (
    tester,
  ) async {
    await pump(tester, const KeyNestVaultManagerScreen());
    await tester.tap(find.text(loc.vaultManagerNewVault).first);
    await tester.pumpAndSettle();
    await submitWith(tester, '1234567', loc.vaultManagerCreate);
    expect(tooShort, findsOneWidget);
    await submitWith(tester, '12345678', loc.vaultManagerCreate);
    expect(tooShort, findsNothing);
    expect(find.text(loc.vaultManagerPasswordMismatch), findsOneWidget);
  });

  testWidgets('an exported vault needs 8 characters', (tester) async {
    final file = KdbxFormat().create(
      Credentials(ProtectedValue.fromString('password123')),
      'Vault',
    );
    final root = file.body.rootGroup;
    root.addEntry(KdbxEntry.create(file, root));
    final kdbxBloc = MockKdbxBloc();
    when(kdbxBloc.openedFiles).thenReturn(OpenedKdbxFiles({}));
    when(kdbxBloc.openedFilesKdbx).thenReturn([file]);
    await pump(
      tester,
      Scaffold(
        body: KeyNestExportOptionsSheet(
          kdbxBloc: kdbxBloc,
          format: KeyNestExportFormat.kdbx,
          initialFile: file,
        ),
      ),
    );

    Future<void> export(String password) async {
      // The second field stays different, so nothing is ever exported.
      await tester.enterText(find.byType(TextFormField).first, password);
      await tester.enterText(find.byType(TextFormField).at(1), 'different');
      await tester.tap(
        find.widgetWithText(FilledButton, loc.importExportExportKdbx),
      );
      await tester.pumpAndSettle();
    }

    await export('1234567');
    expect(tooShort, findsOneWidget);
    await export('12345678');
    expect(tooShort, findsNothing);
    expect(find.text(loc.exportOptionsPasswordMismatch), findsOneWidget);
  });
}
