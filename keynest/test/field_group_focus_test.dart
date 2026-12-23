import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';

void main() {
  testWidgets('only the row whose text is being edited is outlined', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: createTheme(),
        home: const Scaffold(
          body: KeyNestFieldGroup(
            children: [
              TextField(key: Key('first')),
              TextField(key: Key('second')),
            ],
          ),
        ),
      ),
    );

    double outlineOf(String field) {
      final row = tester.widget<AnimatedContainer>(
        find
            .ancestor(
              of: find.byKey(Key(field)),
              matching: find.byType(AnimatedContainer),
            )
            .last,
      );
      final decoration = row.foregroundDecoration! as BoxDecoration;
      return (decoration.border! as Border).top.color.a;
    }

    expect([outlineOf('first'), outlineOf('second')], [0, 0]);

    await tester.tap(find.byKey(const Key('first')));
    await tester.pumpAndSettle();
    expect([outlineOf('first'), outlineOf('second')], [1, 0]);

    await tester.tap(find.byKey(const Key('second')));
    await tester.pumpAndSettle();
    expect([outlineOf('first'), outlineOf('second')], [0, 1]);
  });
}
