import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/screens/preferences.dart';
import 'package:keynest/utils/app_languages.dart';
import 'package:keynest/utils/platform.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:simple_json_persistence/simple_json_persistence.dart';

import 'util/test_util.dart';
import 'util/test_util.mocks.dart';

class _Events extends Mock implements AnalyticsEvents {}

class _Analytics extends Mock implements Analytics {
  @override
  final AnalyticsEvents events = _Events();
}

class _CloudStorage extends Mock implements CloudStorageBloc {
  @override
  Set<Never> get availableCloudStorage => const {};
}

class _Store extends Mock implements SimpleJsonPersistenceWithDefault<AppData> {
  _Store(this._changes);

  final StreamController<AppData> _changes;
  AppData value = AppData();

  @override
  AppData get cachedValue => value;

  @override
  Stream<AppData> get onValueChangedAndLoad async* {
    yield value;
    yield* _changes.stream;
  }
}

/// Keeps the settings in memory.
class _AppDataBloc extends Mock implements AppDataBloc {
  final changes = StreamController<AppData>.broadcast();
  @override
  late final _Store store = _Store(changes);

  @override
  Future<void> updateLanguage(String? languageCode) async {
    store.value = store.value.rebuild((b) => b.localeOverride = languageCode);
    changes.add(store.value);
  }
}

void main() {
  final languages = AppLocalizations.supportedLocales;

  Future<_AppDataBloc> pump(WidgetTester tester, {double textScale = 1}) async {
    KeyNestPlatform.debugOverrideIsAndroid = true;
    addTearDown(() => KeyNestPlatform.debugOverrideIsAndroid = null);
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(360, 5000);
    addTearDown(tester.view.reset);
    final kdbxBloc = MockKdbxBloc();
    when(kdbxBloc.openedFiles).thenReturn(OpenedKdbxFiles({}));
    when(kdbxBloc.openedFilesKdbx).thenReturn([]);
    final appDataBloc = _AppDataBloc();
    addTearDown(appDataBloc.changes.close);
    await tester.pumpWidget(
      StreamBuilder<AppData>(
        stream: appDataBloc.changes.stream,
        initialData: appDataBloc.store.value,
        builder: (context, data) {
          final locale = resolveAppLocale(data.data!.localeOverride, const [
            Locale('en'),
          ]);
          return MultiProvider(
            providers: [
              Provider<KdbxBloc>.value(value: kdbxBloc),
              Provider<AppDataBloc>.value(value: appDataBloc),
              Provider<Analytics>.value(value: _Analytics()),
              ListenableProvider<CloudStorageBloc>.value(
                value: _CloudStorage(),
              ),
              Provider<Env>.value(value: TestEnv(EnvSecretsFake(''))),
              Provider<CommonFields>.value(
                value: CommonFields(lookupAppLocalizations(locale)),
              ),
            ],
            child: MaterialApp(
              theme: keyNestLightTheme,
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: languages,
              builder: (context, child) => MediaQuery.withClampedTextScaling(
                minScaleFactor: textScale,
                maxScaleFactor: textScale,
                child: child!,
              ),
              home: Scaffold(
                body: SingleChildScrollView(child: PreferencesBody()),
              ),
            ),
          );
        },
      ),
    );
    await tester.pumpAndSettle();
    return appDataBloc;
  }

  testWidgets('the app changes its language at once, and back', (tester) async {
    final appDataBloc = await pump(tester);

    for (final locale in [...languages.skip(1), languages.first]) {
      final code = locale.languageCode;
      final before = AppLocalizations.of(
        tester.element(find.byType(PreferencesBody)),
      );
      await tester.tap(find.text(before.preferenceLanguage));
      await tester.pumpAndSettle();
      await tester.tap(find.text(appLanguageNames[code]!).last);
      await tester.pumpAndSettle();
      expect(appDataBloc.store.value.localeOverride, code);
      expect(
        find.text(lookupAppLocalizations(locale).preferenceTheme),
        findsOneWidget,
      );
    }

    final loc = lookupAppLocalizations(languages.first);
    await tester.tap(find.text(loc.preferenceLanguage));
    await tester.pumpAndSettle();
    await tester.tap(find.text(loc.preferenceSystemDefault).last);
    await tester.pumpAndSettle();
    expect(appDataBloc.store.value.localeOverride, isNull);
  });

  for (final locale in languages) {
    testWidgets('$locale settings fit a small phone with text at twice the '
        'size', (tester) async {
      final appDataBloc = await pump(tester, textScale: 2);
      await appDataBloc.updateLanguage(locale.languageCode);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
