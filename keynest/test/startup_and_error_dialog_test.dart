import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/keynest_startup_screen.dart';
import 'package:keynest/utils/dialog_utils.dart';

void main() {
  testWidgets('startup screen shows the loader in the chosen theme', (
    tester,
  ) async {
    await tester.pumpWidget(
      const KeyNestStartupScreen(themeMode: ThemeMode.dark),
    );
    await tester.pump(const Duration(milliseconds: 700));
    final loader = find.byType(KeyNestLoader);
    expect(loader, findsOneWidget);
    expect(Theme.of(tester.element(loader)).brightness, Brightness.dark);
    expect(find.byType(Navigator), findsNothing);
    expect(tester.takeException(), isNull);
  });

  group('unhandled errors', () {
    late GlobalKey<NavigatorState> navigator;
    var now = DateTime(2026);

    Future<void> pumpApp(WidgetTester tester) async {
      navigator = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navigator,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(),
        ),
      );
    }

    Future<void> report(WidgetTester tester, String message) async {
      withClock(Clock(() => now), () {
        DialogUtils.showUnhandledErrorDialog(
          navigator.currentState!.overlay!.context,
          message,
        );
      });
      await tester.pumpAndSettle();
    }

    testWidgets('the same error does not come back when it is closed', (
      tester,
    ) async {
      await pumpApp(tester);
      await report(tester, 'timer broke');
      await report(tester, 'timer broke');
      await report(tester, 'something else');
      expect(find.byType(AlertDialog), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await report(tester, 'timer broke');
      expect(find.byType(AlertDialog), findsNothing);
      await report(tester, 'a new problem');
      expect(find.text('a new problem'), findsOneWidget);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
    });

    testWidgets(
      'an error dialog removed by locking does not block later ones',
      (
        tester,
      ) async {
        now = now.add(const Duration(hours: 1));
        await pumpApp(tester);
        await report(tester, 'first');
        expect(find.byType(AlertDialog), findsOneWidget);

        // What locking does.
        navigator.currentState!.pushAndRemoveUntil(
          MaterialPageRoute<void>(builder: (_) => const Scaffold()),
          (_) => false,
        );
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsNothing);

        await report(tester, 'second');
        expect(find.text('second'), findsOneWidget);
      },
    );
  });
}
