import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/main.dart';

String _projectedPortfolioValue(WidgetTester tester) {
  final card = find.ancestor(
    of: find.text('Projected Portfolio Value'),
    matching: find.byType(Card),
  ).first;
  final texts = tester.widgetList<Text>(
    find.descendant(of: card, matching: find.byType(Text)),
  );
  return texts.last.data!;
}

void main() {
  testWidgets('What If values and results persist after changing tabs',
      (tester) async {
    await tester.pumpWidget(const WealthTrackerApp());
    await tester.tap(find.text('What If').last);
    await tester.pumpAndSettle();

    const values = ['30', '100000', '800', '6', '55'];
    for (var index = 0; index < values.length; index++) {
      await tester.enterText(
        find.byType(TextField).at(index),
        values[index],
      );
      await tester.pump();
    }
    final resultBeforeLeaving = _projectedPortfolioValue(tester);

    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('What If').last);
    await tester.pumpAndSettle();

    final fields =
        tester.widgetList<TextField>(find.byType(TextField)).toList();
    expect(fields.map((field) => field.controller!.text), values);
    expect(_projectedPortfolioValue(tester), resultBeforeLeaving);
  });
}
