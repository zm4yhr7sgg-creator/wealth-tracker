import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/main.dart';

void main() {
  testWidgets('shows the Wealth Tracker home screen', (tester) async {
    await tester.pumpWidget(const WealthTrackerApp());

    expect(find.text('Wealth Tracker'), findsOneWidget);
    expect(find.text('Wealth Score'), findsOneWidget);
    expect(find.text('Net Worth'), findsOneWidget);
    expect(find.text('Goals'), findsOneWidget);
    expect(find.text('What If'), findsOneWidget);
  });
}
