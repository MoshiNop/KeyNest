/// Draws the pictures of the app for the README, with a made-up vault.
///
/// Run from the `keynest` folder:  flutter test tool/readme_screenshots.dart
library;

import 'dart:async';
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
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/common_fields.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/screens/keynest_home_shell.dart';
import 'package:keynest/ui/screens/keynest_import_export.dart';
import 'package:keynest/ui/screens/keynest_vault_health_screen.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/screens/password_generator.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/utils/platform.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../test/util/test_util.dart';
import '../test/util/test_util.mocks.dart';

const _out = '../docs/assets/screenshots';
const _phone = Size(412, 892);
const _desktop = Size(1280, 800);
const _scale = 1.5;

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

/// Rounds the corners, and puts phone screens into a plain phone with the bars
/// of the system, which are not part of the app.
Future<ui.Image> _frame(
  ui.Image screen,
  Brightness brightness, {
  required bool isPhone,
}) {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(_scale);
  final edge = isPhone ? 10.0 : 1.0;
  final width = screen.width / _scale;
  final height = screen.height / _scale;
  final outer = Offset.zero & Size(width + 2 * edge, height + 2 * edge);
  final radius = isPhone ? 54.0 : 14.0;
  canvas
    ..drawRRect(
      RRect.fromRectAndRadius(outer, Radius.circular(radius)),
      Paint()
        ..color = isPhone
            ? const Color(0xFF2B2B35)
            : const Color(0xFF8E8E99).withValues(alpha: .5),
    )
    ..save()
    ..translate(edge, edge)
    ..clipRRect(
      RRect.fromRectAndRadius(
        Offset.zero & Size(width, height),
        Radius.circular(radius - edge),
      ),
    )
    ..save()
    ..scale(1 / _scale)
    ..drawImage(screen, Offset.zero, Paint())
    ..restore();
  if (isPhone) {
    final ink = brightness == Brightness.dark
        ? const Color(0xFFECECF1)
        : const Color(0xFF1D1D23);
    final fill = Paint()..color = ink;
    TextPainter(
        text: TextSpan(
          text: '9:41',
          style: TextStyle(
            fontFamily: 'GoogleSansFlex',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: ink,
          ),
        ),
        textDirection: TextDirection.ltr,
      )
      ..layout()
      ..paint(canvas, const Offset(32, 15));
    // Camera, signal, battery, and the bar for gestures.
    canvas.drawCircle(
      Offset(width / 2, 24),
      9,
      Paint()..color = const Color(0xFF101014),
    );
    for (var i = 0; i < 4; i++) {
      final bar = 4.0 + 2.6 * i;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(width - 81 + 4.6 * i, 30 - bar, 3.2, bar),
          const Radius.circular(1),
        ),
        fill,
      );
    }
    canvas
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(width - 56, 18.5, 22, 11),
          const Radius.circular(3.5),
        ),
        Paint()
          ..color = ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(width - 54, 20.5, 15, 7),
          const Radius.circular(1.8),
        ),
        fill,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(width / 2, height - 11),
            width: 120,
            height: 4,
          ),
          const Radius.circular(2),
        ),
        fill,
      );
  }
  canvas.restore();
  return recorder.endRecording().toImage(
    (outer.width * _scale).round(),
    (outer.height * _scale).round(),
  );
}

void main() {
  final scope = KeyNestVaultScope.instance;
  final frame = GlobalKey();
  late KdbxFile vault;
  late KdbxEntry shown;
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
    if (title == 'Harbor Airlines') {
      shown = entry;
    }
  }

  void login(
    String title,
    String site, {
    String category = '',
    String password = 'Quiet-Maple7-Lantern-Orbit',
    String? secret,
    bool favorite = false,
  }) => add(title, {
    'UserName': 'maya@example.com',
    'Password': '$password${title.length}${title[0]}',
    'URL': 'https://$site.example',
    if (category.isNotEmpty) 'ItemCategory': category,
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
    login(
      'Acorn Bank',
      'acornbank',
      category: 'Finance',
      secret: 'JBSWY3DPEHPK3PXP',
      favorite: true,
    );
    login(
      'Bluebird Mail',
      'bluebirdmail',
      category: 'Email',
      secret: 'KRSXG5CTMVRXEZLU',
    );
    login('City Library', 'citylibrary', category: 'Education');
    login('Fern & Fig Market', 'fernandfig', category: 'Shopping');
    login(
      'Harbor Airlines',
      'harbor',
      category: 'Travel',
      secret: 'NB2W45DFOIZA2YTB',
      favorite: true,
    );
    login('Lumen Energy', 'lumenenergy', category: 'Utilities');
    login('Night Owl Music', 'nightowlmusic', category: 'Entertainment');
    login(
      'Paperplane Cloud',
      'paperplane',
      category: 'Work',
      secret: 'MFRGGZDFMZTWQ2LK',
    );
    login(
      'Pixel & Grain',
      'pixelandgrain',
      category: 'Social',
      secret: 'ONSWG4TFOQYTEMZU',
    );
    login('Trailhead Sports', 'trailhead', category: 'Shopping');
    login(
      'Willow Health',
      'willowhealth',
      category: 'Health',
      secret: 'GEZDGNBVGY3TQOJQ',
    );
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
    Future<void> Function(BuildContext context)? open,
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
      if (open != null) {
        unawaited(open(tester.element(find.byType(Scaffold).first)));
        await settle();
      }
      if (then != null) {
        await then(tester);
        await settle();
      }
      await tester.runAsync(() async {
        final boundary =
            frame.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: _scale);
        final framed = await _frame(image, brightness, isPhone: !desktop);
        final png = await framed.toByteData(format: ui.ImageByteFormat.png);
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

  const light = Brightness.light;
  const dark = Brightness.dark;
  shot('vault', brightness: light);
  shot(
    'login',
    brightness: light,
    open: (c) => Navigator.push(c, EntryDetailsScreen.route(entry: shown)),
  );
  shot('two-factor', brightness: light, tab: 4);
  shot('cards', brightness: light, tab: 2);
  shot('vault-dark', brightness: dark);
  shot(
    'generator-dark',
    brightness: dark,
    open: (c) => Navigator.push(
      c,
      PasswordGeneratorScreen.route(finishButton: FinishButtonStyle.done),
    ),
  );
  shot(
    'health-dark',
    brightness: dark,
    open: (c) => Navigator.push(c, KeyNestVaultHealthScreen.route()),
  );
  shot(
    'import-dark',
    brightness: dark,
    open: (c) => Navigator.push(c, KeyNestImportExportScreen.route()),
  );
  for (final (name, brightness) in [
    ('desktop', light),
    ('desktop-dark', dark),
  ]) {
    shot(
      name,
      brightness: brightness,
      desktop: true,
      then: (tester) => tester.tap(find.text('Harbor Airlines').first),
    );
  }
}
