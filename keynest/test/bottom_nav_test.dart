import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/widgets/keynest_nav_bar.dart';

void main() {
  testWidgets('every tab answers once, also at its edge, on a small phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final taps = <int>[];
    var current = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: createTheme(),
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: 2,
          child: StatefulBuilder(
            builder: (context, setState) => Scaffold(
              bottomNavigationBar: KeyNestBottomNav(
                currentIndex: current,
                onTap: (index) {
                  taps.add(index);
                  setState(() => current = index);
                },
              ),
            ),
          ),
        ),
      ),
    );

    const labels = ['Secrets', 'Records', 'Cards', 'Notes', '2FA'];
    for (final label in labels.reversed) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }
    expect(taps, [4, 3, 2, 1, 0]);

    // Above the block, still within the bar.
    taps.clear();
    final bar = tester.getRect(find.byType(KeyNestBottomNav));
    await tester.tapAt(Offset(bar.center.dx, bar.top + 4));
    await tester.pumpAndSettle();
    expect(taps, [2]);
    expect(tester.takeException(), isNull);
  });
}
