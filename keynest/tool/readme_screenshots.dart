/// Takes the pictures of the app for the README, with a made-up vault. After it,
/// generate_readme_showcase.py puts them together.
///
/// Run from the `keynest` folder:  flutter test tool/readme_screenshots.dart
library;

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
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
import 'package:keynest/services/keynest_dynamic_icon_service.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/screens/keynest_home_shell.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/utils/platform.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../test/util/test_util.dart';
import '../test/util/test_util.mocks.dart';

const _out = 'build/readme_screenshots';
const _phone = Size(412, 892);
const _desktop = Size(1180, 740);
const _scale = 2.0;

class _FakeAnalyticsEvents extends Mock implements AnalyticsEvents {}

class _FakeAnalytics extends Mock implements Analytics {
  @override
  final AnalyticsEvents events = _FakeAnalyticsEvents();
}

Future<void> _loadFonts() async {
  final manifest =
      jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final family in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(family['family'] as String);
    for (final font in family['fonts'] as List) {
      loader.addFont(rootBundle.load((font as Map)['asset'] as String));
    }
    await loader.load();
  }
}

void main() {
  final scope = KeyNestVaultScope.instance;
  final frame = GlobalKey();
  late KdbxFile vault;
  late MockKdbxBloc bloc;

  setUpAll(() async {
    await initializeDateFormatting('en', null);
    await _loadFonts();
    Directory(_out).createSync(recursive: true);
  });

  void add(String title, Map<String, String> fields) {
    final root = vault.body.rootGroup;
    final entry = KdbxEntry.create(vault, root);
    root.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
    fields.forEach((k, v) => entry.setString(KdbxKey(k), PlainValue(v)));
  }

  void login(
    String title,
    String site,
    String category, {
    String password = 'Quiet-Maple7-Lantern-Orbit',
    String? secret,
    bool favorite = false,
  }) => add(title, {
    'UserName': 'maya@example.com',
    'Password': '$password${title.length}${title[0]}',
    'URL': 'https://$site',
    'ItemCategory': category,
    if (secret != null)
      'OTPAuth':
          'otpauth://totp/$title:maya@example.com'
          '?secret=$secret&issuer=${Uri.encodeComponent(title)}',
    if (favorite) 'is_favorite': 'true',
  });

  void card(String title, String number, String network, String a, String b) =>
      add(title, {
        'ItemType': 'card',
        'Cardholder': 'Maya Hansen',
        'Password': number,
        'Expiry': '08/30',
        'CVV': '123',
        'Network': network,
        'CardType': 'Credit',
        'CardColorHex': a,
        'CardSecondaryColorHex': b,
      });

  setUp(() async {
    vault = KdbxFormat().create(
      Credentials(ProtectedValue.fromString('pass')),
      'Personal',
    );
    login('Airbnb', 'airbnb.com', 'Travel');
    login('Discord', 'discord.com', 'Social', secret: 'JBSWY3DPEHPK3PXP');
    login('Dropbox', 'dropbox.com', 'Work', secret: 'KRSXG5CTMVRXEZLU');
    login('Figma', 'figma.com', 'Work');
    login(
      'GitHub',
      'github.com',
      'Work',
      secret: 'NB2W45DFOIZA2YTB',
      favorite: true,
    );
    login(
      'Google',
      'google.com',
      'Email',
      secret: 'MFRGGZDFMZTWQ2LK',
      favorite: true,
    );
    login('LinkedIn', 'linkedin.com', 'Work');
    login('Netflix', 'netflix.com', 'Entertainment');
    login('Notion', 'notion.so', 'Work');
    login('PayPal', 'paypal.com', 'Finance', secret: 'ONSWG4TFOQYTEMZU');
    login('Reddit', 'reddit.com', 'Social', secret: 'GEZDGNBVGY3TQOJQ');
    login('Spotify', 'spotify.com', 'Entertainment');
    card('Everyday card', '4111111111111111', 'Visa', '#6E56CF', '#1E293B');
    card('Travel card', '5555555555554444', 'Mastercard', '#10B981', '#0F172A');
    card('Savings card', '4012888888881881', 'Visa', '#1E293B', '#0F172A');
    add('Home Wi-Fi', {
      'ItemType': 'note',
      'Notes': 'The guest network is on the card in the hall.',
    });

    add('Passport', {
      'ItemType': 'record',
      'RecordType': 'Passport',
      'ItemCategory': 'Record',
    });
    // The app loads the logos of the sites itself. Tests have no network unless
    // it is asked for.
    HttpOverrides.global = null;
    final icons = KeyNestDynamicIconService.instance
      ..networkFetchEnabled = true;
    await Future.wait([
      for (final entry in vault.body.rootGroup.entries)
        icons.getIcon(entry.getString(KdbxKeyCommon.URL)?.getText()),
    ]);
    icons.networkFetchEnabled = false;
    // Otherwise the list warns about changes that are not saved.
    await vault.save();

    final source = FileSourceUrl(
      Uri.parse('https://example.com/Personal.kdbx'),
      uuid: 'readme',
      databaseName: 'Personal',
    );
    final opened = KdbxOpenedFile(
      fileSource: source,
      openedFile: OpenedFile.fromFileSource(source, 'Personal'),
      kdbxFile: vault,
      kdbxFileContent: FileContent(Uint8List(0)),
    );
    bloc = MockKdbxBloc();
    when(bloc.openedFiles).thenReturn(OpenedKdbxFiles({source: opened}));
    when(bloc.openedFilesKdbx).thenReturn([vault]);
    when(bloc.openedFilesWithSources).thenReturn([MapEntry(source, vault)]);
    when(bloc.fileForKdbxFile(any)).thenReturn(opened);
  });

  void shot(
    String name, {
    required Brightness brightness,
    int tab = 0,
    bool desktop = false,
    Future<void> Function(WidgetTester tester)? then,
  }) {
    testWidgets(name, (tester) async {
      KeyNestPlatform.debugOverrideIsAndroid = !desktop;
      KeyNestPlatform.debugOverrideIsIOS = false;
      debugDisableShadows = false;
      final size = desktop ? _desktop : _phone;
      tester.view
        ..devicePixelRatio = 2
        ..physicalSize = size * 2
        ..padding = FakeViewPadding(
          top: desktop ? 0 : 88,
          bottom: desktop ? 0 : 40,
        )
        ..viewPadding = FakeViewPadding(
          top: desktop ? 0 : 88,
          bottom: desktop ? 0 : 40,
        );
      addTearDown(tester.view.reset);
      // A code that is about to expire shows a red countdown.
      await tester.runAsync(() async {
        while (DateTime.now().second % 30 > 16) {
          await Future<void>.delayed(const Duration(milliseconds: 200));
        }
      });
      scope
        ..setSearchQuery('')
        ..setActiveTab(tab);
      await tester.pumpWidget(
        RepaintBoundary(
          key: frame,
          child: MultiProvider(
            providers: [
              Provider<KdbxBloc>.value(value: bloc),
              Provider<OpenedKdbxFiles>.value(value: bloc.openedFiles),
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
              debugShowCheckedModeBanner: false,
              theme: brightness == Brightness.dark
                  ? keyNestDarkTheme
                  : keyNestLightTheme,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: desktop
                  ? MainAppTabletScaffold()
                  : const KeyNestHomeShell(),
            ),
          ),
        ),
      );
      // No pumpAndSettle: the countdowns of the 2FA codes never settle.
      Future<void> settle() async {
        for (var i = 0; i < 12; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 150));
        }
      }

      await settle();
      if (then != null) {
        await then(tester);
        await settle();
      }
      await tester.runAsync(() async {
        final boundary =
            frame.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: _scale);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$_out/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
      });
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
      scope.setActiveTab(0);
      debugDisableShadows = true;
      KeyNestPlatform.debugOverrideIsAndroid = null;
      KeyNestPlatform.debugOverrideIsIOS = null;
    });
  }

  for (final brightness in Brightness.values) {
    final theme = brightness.name;
    shot(
      'windows-$theme',
      brightness: brightness,
      desktop: true,
      then: (tester) => tester.tap(find.text('GitHub').first),
    );
    shot('android-vault-$theme', brightness: brightness);
    shot('android-2fa-$theme', brightness: brightness, tab: 4);
  }
}
