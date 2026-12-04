import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/main.dart';

Future<void> _openWhatIf(WidgetTester tester, Size size) async {
  await tester.binding.setSurfaceSize(size);
  await tester.pumpWidget(const WealthTrackerApp());
  await tester.tap(find.text('What If').last);
  await tester.pumpAndSettle();
}

Finder _cardContaining(String text) => find.ancestor(
      of: find.text(text),
      matching: find.byType(Card),
    ).first;

void main() {
  testWidgets('What If sections align in columns on wide screens',
      (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await _openWhatIf(tester, const Size(1200, 900));

    final inputCard = _cardContaining('Current Age');
    final resultsCard = _cardContaining('Projected Portfolio Value');
    final inputRect = tester.getRect(inputCard);
    final resultsRect = tester.getRect(resultsCard);

    expect(inputRect.left, lessThan(resultsRect.left));
    expect((inputRect.top - resultsRect.top).abs(), lessThan(1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('What If sections stack on narrow screens', (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await _openWhatIf(tester, const Size(390, 844));

    final inputCard = _cardContaining('Current Age');
    final resultsCard = _cardContaining('Projected Portfolio Value');

    expect(
      tester.getTopLeft(inputCard).dy,
      lessThan(tester.getTopLeft(resultsCard).dy),
    );
    expect(tester.takeException(), isNull);
  });
}
