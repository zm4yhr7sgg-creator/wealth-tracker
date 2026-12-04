import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/main.dart';

void main() {
  testWidgets('Financial Freedom Progress opens the calculator',
      (tester) async {
    await tester.pumpWidget(const WealthTrackerApp());

    await tester.tap(find.text('Financial Freedom Progress'));
    await tester.pumpAndSettle();

    expect(find.text('Financial Freedom Calculator'), findsOneWidget);
    expect(find.text('Your Million-Dollar Goal'), findsOneWidget);
    expect(find.text('Investment Information'), findsOneWidget);
    expect(find.text('Monthly Savings'), findsOneWidget);
    expect(find.text('Mortgage'), findsOneWidget);
    expect(find.text('Projected Net Worth'), findsOneWidget);
  });
}
