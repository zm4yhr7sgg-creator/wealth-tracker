import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/models/net_worth_state.dart';

void main() {
  group('Assets and debts net worth', () {
    test('ignores entries until a category and amount are provided', () {
      final state = NetWorthState();
      state.updateAmount(0, '150000');
      state.updateDebtAmount(0, '50000');
      expect(state.totalAssets, 0);
      expect(state.totalDebts, 0);
      expect(state.currentNetWorth, 0);

      state.updateCategory(0, 'Property Value');
      state.updateDebtCategory(0, 'Mortgage');
      expect(state.totalAssets, 150000);
      expect(state.totalDebts, 50000);
      expect(state.currentNetWorth, 100000);
      state.dispose();
    });

    test('supports assets without debts', () {
      final state = NetWorthState();
      state.updateCategory(0, 'Cash Accounts');
      state.updateAmount(0, '150000');

      expect(state.totalAssets, 150000);
      expect(state.totalDebts, 0);
      expect(state.currentNetWorth, 150000);
      state.dispose();
    });

    test('supports debts without assets and negative net worth', () {
      final state = NetWorthState();
      state.updateDebtCategory(0, 'Student Debt');
      state.updateDebtAmount(0, '50000');

      expect(state.totalAssets, 0);
      expect(state.totalDebts, 50000);
      expect(state.currentNetWorth, -50000);
      state.dispose();
    });

    test('calculates both assets greater than debts and debts greater than assets', () {
      final state = NetWorthState();
      state.updateCategory(0, 'Vehicle');
      state.updateAmount(0, '150000');
      state.updateDebtCategory(0, 'Mortgage');
      state.updateDebtAmount(0, '50000');
      expect(state.currentNetWorth, 100000);

      state.updateDebtAmount(0, '200000');
      expect(state.currentNetWorth, -50000);
      state.dispose();
    });

    test('limits each section to ten rows', () {
      final state = NetWorthState();
      for (var index = 1; index < 10; index++) {
        state.addEntry();
        state.addDebtEntry();
      }
      state.addEntry();
      state.addDebtEntry();

      expect(state.entries, hasLength(10));
      expect(state.debtEntries, hasLength(10));
      state.dispose();
    });
  });
}
