import 'package:flip_card_ce/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

bool _painted(WidgetTester tester, String text) {
  final visibility = find.ancestor(
    of: find.text(text),
    matching: find.byWidgetPredicate((w) => w is Visibility && !w.visible),
  );
  return visibility.evaluate().isEmpty;
}

bool _transformed(WidgetTester tester, String text) => find
    .ancestor(of: find.text(text), matching: find.byType(Transform))
    .evaluate()
    .isNotEmpty;

void main() {
  Widget app(FlipCardController c) => MaterialApp(
        home: Center(
          child: FlipCard(
            controller: c,
            front: const SizedBox(width: 100, height: 60, child: Text('front')),
            back: const SizedBox(width: 100, height: 60, child: Text('back')),
          ),
        ),
      );

  testWidgets('at rest only the visible side is painted, without transform',
      (tester) async {
    final controller = FlipCardController();
    await tester.pumpWidget(app(controller));
    expect(_painted(tester, 'front'), isTrue);
    expect(_painted(tester, 'back'), isFalse);
    expect(_transformed(tester, 'front'), isFalse);

    controller.flip();
    await tester.pumpAndSettle();
    expect(_painted(tester, 'front'), isFalse);
    expect(_painted(tester, 'back'), isTrue);
    expect(_transformed(tester, 'back'), isFalse);
  });

  testWidgets('during the flip the moving side is transformed', (tester) async {
    final controller = FlipCardController();
    await tester.pumpWidget(app(controller));
    controller.flip();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_transformed(tester, 'front'), isTrue);
    expect(_painted(tester, 'front'), isTrue);
    await tester.pumpAndSettle();
  });
}
