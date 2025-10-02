// widgets/expenses_chart.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/expenses_provider.dart';
import '../models/expense.dart';

class ExpensesChart extends ConsumerWidget {
  const ExpensesChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expensesProvider);

    // Group totals by category
    final categoryTotals = {
      for (var cat in Category.values) cat: 0.0,
    };

    for (var e in expenses) {
      categoryTotals[e.category] = categoryTotals[e.category]! + e.amount;
    }

    final maxAmount = categoryTotals.values.isEmpty
        ? 0.0
        : categoryTotals.values.reduce((a, b) => a > b ? a : b);

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: categoryTotals.entries.map((entry) {
            final fill = maxAmount == 0 ? 0.0 : entry.value / maxAmount;

            return Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // bar
                  Container(
                    height: 100,
                    width: 20,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: FractionallySizedBox(
                      heightFactor: fill,
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Icon(categoryIcons[entry.key]),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
