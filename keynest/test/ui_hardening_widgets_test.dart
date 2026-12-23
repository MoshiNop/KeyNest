import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/ui/widgets/keynest_dispose_scope.dart';
import 'package:keynest/ui/widgets/keynest_payment_card.dart';

void main() {
  group('payment card foreground follows the card colour', () {
    Future<void> pumpCard(WidgetTester tester, Color? cardColor) =>
        tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: cardColor == null
                  ? const KeyNestPaymentCardView(cardNetwork: 'Visa')
                  : KeyNestPaymentCardView(
                      cardNetwork: 'Visa',
                      cardColor: cardColor,
                    ),
            ),
          ),
        );

    Color? colorOf(WidgetTester tester, String text) =>
        tester.widget<Text>(find.text(text)).style?.color;

    BoxDecoration decorationOf(WidgetTester tester) => tester
        .widgetList<Container>(find.byType(Container))
        .map((c) => c.decoration)
        .whereType<BoxDecoration>()
        .firstWhere((d) => d.gradient != null);

    testWidgets('dark cards keep white text and the dark gradient end', (
      tester,
    ) async {
      for (final color in <Color?>[
        null,
        const Color(0xFF1E293B),
        const Color(0xFF6E56CF),
        const Color(0xFFEF4444),
        const Color(0xFF0EA5E9),
        const Color(0xFF0284C7),
        const Color(0xFF111827),
      ]) {
        await pumpCard(tester, color);
        expect(colorOf(tester, 'VISA'), Colors.white, reason: '$color');
        expect(colorOf(tester, 'MM/YY'), Colors.white70, reason: '$color');
        expect(
          decorationOf(tester).gradient!.colors.last,
          const Color(0xFF0F172A),
          reason: '$color',
        );
      }
    });

    testWidgets('light cards get dark text', (tester) async {
      const amber = Color(0xFFF59E0B);
      await pumpCard(tester, amber);
      final foreground = colorOf(tester, 'VISA')!;
      expect(
        ThemeData.estimateBrightnessForColor(foreground),
        Brightness.dark,
      );
      // WCAG contrast of the text against the card colour.
      final contrast =
          (amber.computeLuminance() + 0.05) /
          (foreground.computeLuminance() + 0.05);
      expect(contrast, greaterThan(4.5));
      // and no dark gradient end for the dark text to vanish on.
      expect(
        decorationOf(tester).gradient!.colors.last,
        isNot(const Color(0xFF0F172A)),
      );
    });

    testWidgets('an explicit secondary colour is respected', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: KeyNestPaymentCardView(
              cardColor: Color(0xFFF59E0B),
              secondaryColor: Color(0xFF123456),
            ),
          ),
        ),
      );
      expect(
        decorationOf(tester).gradient!.colors.last,
        const Color(0xFF123456),
      );
    });
  });

  testWidgets('KeyNestDisposeScope disposes only once it leaves the tree', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'folder');
    var disposed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (ctx) => KeyNestDisposeScope(
                disposables: [controller],
                child: AlertDialog(
                  content: TextField(controller: controller),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    bool isDisposed() {
      if (disposed) {
        return true;
      }
      try {
        void noop() {}
        controller.addListener(noop);
        controller.removeListener(noop);
        return false;
      } catch (_) {
        return disposed = true;
      }
    }

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(isDisposed(), isFalse);

    await tester.tap(find.text('Close'));
    // the route is on its way out: the text field is still being built.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));
    expect(find.byType(TextField), findsOneWidget);
    expect(isDisposed(), isFalse);
    expect(tester.takeException(), isNull);

    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
    expect(isDisposed(), isTrue);
  });
}
