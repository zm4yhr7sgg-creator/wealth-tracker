import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/net_worth_state.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_card_entrance.dart';
import '../widgets/net_worth_card.dart';

class NetWorthCalculatorScreen extends StatelessWidget {
  final NetWorthState state;

  const NetWorthCalculatorScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      appBar: AppBar(title: const Text('Net Worth Calculator')),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: state,
          builder: (context, _) => SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 850;
                final contentWidth = constraints.maxWidth > 1200
                    ? 1200.0
                    : constraints.maxWidth;
                final assets = _EntrySection(
                  title: 'Assets',
                  description:
                      'Things you own that have financial value, such as vehicles, property, cash, and investments.',
                  categories: NetWorthState.categories,
                  entryCount: state.entries.length,
                  categoryAt: (index) => state.entries[index].category,
                  amountAt: (index) => state.entries[index].amount,
                  keyAt: (index) => state.entries[index],
                  onCategoryChanged: state.updateCategory,
                  onAmountChanged: state.updateAmount,
                  onAdd: state.addEntry,
                  onRemove: state.removeEntry,
                  addLabel: 'Add Asset',
                );
                final debts = _EntrySection(
                  title: 'Debts',
                  description:
                      'Money you owe, including mortgages, vehicle loans, student loans, and other outstanding balances.',
                  categories: NetWorthState.debtCategories,
                  entryCount: state.debtEntries.length,
                  categoryAt: (index) => state.debtEntries[index].category,
                  amountAt: (index) => state.debtEntries[index].amount,
                  keyAt: (index) => state.debtEntries[index],
                  onCategoryChanged: state.updateDebtCategory,
                  onAmountChanged: state.updateDebtAmount,
                  onAdd: state.addDebtEntry,
                  onRemove: state.removeDebtEntry,
                  addLabel: 'Add Debt',
                );

                return Center(
                  child: SizedBox(
                    width: contentWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Enter what you own and owe to calculate your current net worth.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        const SizedBox(height: 20),
                        if (isWide)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: assets),
                              const SizedBox(width: 20),
                              Expanded(child: debts),
                            ],
                          )
                        else ...[
                          assets,
                          const SizedBox(height: 20),
                          debts,
                        ],
                        const SizedBox(height: 20),
                        _NetWorthTotals(state: state),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _EntrySection extends StatelessWidget {
  final String title;
  final String description;
  final List<String> categories;
  final int entryCount;
  final String? Function(int index) categoryAt;
  final String Function(int index) amountAt;
  final Object Function(int index) keyAt;
  final void Function(int index, String category) onCategoryChanged;
  final void Function(int index, String amount) onAmountChanged;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;
  final String addLabel;

  const _EntrySection({
    required this.title,
    required this.description,
    required this.categories,
    required this.entryCount,
    required this.categoryAt,
    required this.amountAt,
    required this.keyAt,
    required this.onCategoryChanged,
    required this.onAmountChanged,
    required this.onAdd,
    required this.onRemove,
    required this.addLabel,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedCardEntrance(
      child: Card(
        color: AppColors.cardBlue,
        elevation: 6,
        shadowColor: Colors.black38,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.accentYellow,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(color: Colors.white70, height: 1.35),
              ),
              const SizedBox(height: 18),
              for (var index = 0; index < entryCount; index++) ...[
                _EntryInputRow(
                  key: ObjectKey(keyAt(index)),
                  category: categoryAt(index),
                  amount: amountAt(index),
                  categories: categories,
                  onCategoryChanged: (category) {
                    if (category != null) onCategoryChanged(index, category);
                  },
                  onAmountChanged: (amount) =>
                      onAmountChanged(index, amount),
                  onRemove: () => onRemove(index),
                ),
                if (index < entryCount - 1)
                  const Divider(height: 24, color: Colors.white30),
              ],
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: entryCount < 10 ? onAdd : null,
                  icon: const Icon(Icons.add),
                  label: Text(addLabel),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.accentYellow,
                    side: const BorderSide(color: AppColors.accentYellow),
                  ),
                ),
              ),
              if (entryCount == 10)
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text(
                    'You can add up to 10 entries.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EntryInputRow extends StatefulWidget {
  final String? category;
  final String amount;
  final List<String> categories;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String> onAmountChanged;
  final VoidCallback onRemove;

  const _EntryInputRow({
    super.key,
    required this.category,
    required this.amount,
    required this.categories,
    required this.onCategoryChanged,
    required this.onAmountChanged,
    required this.onRemove,
  });

  @override
  State<_EntryInputRow> createState() => _EntryInputRowState();
}

class _EntryInputRowState extends State<_EntryInputRow> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.amount);
  }

  @override
  void didUpdateWidget(covariant _EntryInputRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.amount != widget.amount && _controller.text != widget.amount) {
      _controller.text = widget.amount;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final category = DropdownButtonFormField<String>(
          initialValue: widget.category,
          isExpanded: true,
          hint: const Text('Select', style: TextStyle(color: Colors.white70)),
          decoration: _inputDecoration('Category'),
          dropdownColor: AppColors.cardBlue,
          style: const TextStyle(color: Colors.white),
          iconEnabledColor: AppColors.accentYellow,
          items: widget.categories
              .map((value) => DropdownMenuItem(value: value, child: Text(value)))
              .toList(),
          onChanged: widget.onCategoryChanged,
        );
        final amount = TextFormField(
          controller: _controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
          ],
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Amount').copyWith(
            prefixText: '\$ ',
            prefixStyle: const TextStyle(color: Colors.white70),
          ),
          onChanged: widget.onAmountChanged,
        );
        final remove = IconButton(
          tooltip: 'Remove entry',
          onPressed: widget.onRemove,
          icon: const Icon(Icons.delete_outline, color: AppColors.accentYellow),
        );

        if (constraints.maxWidth < 400) {
          return Column(
            children: [
              Row(children: [Expanded(child: category), remove]),
              const SizedBox(height: 10),
              amount,
            ],
          );
        }
        return Row(
          children: [
            Expanded(flex: 5, child: category),
            const SizedBox(width: 10),
            Expanded(flex: 4, child: amount),
            remove,
          ],
        );
      },
    );
  }
}

class _NetWorthTotals extends StatelessWidget {
  final NetWorthState state;

  const _NetWorthTotals({required this.state});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBlue,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        child: Column(
          children: [
            const Text(
              'Current Net Worth',
              style: TextStyle(
                color: AppColors.accentYellow,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              formatCurrency(state.currentNetWorth),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.accentYellow,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 18),
              child: Divider(color: Colors.white30, height: 1),
            ),
            Row(
              children: [
                Expanded(
                  child: _TotalAmount(
                    label: 'Total Assets',
                    value: formatCurrency(state.totalAssets),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TotalAmount(
                    label: 'Total Debts',
                    value: formatCurrency(state.totalDebts),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TotalAmount extends StatelessWidget {
  final String label;
  final String value;

  const _TotalAmount({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.accentYellow,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

InputDecoration _inputDecoration(String label) => InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.white54),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.accentYellow, width: 2),
      ),
    );
