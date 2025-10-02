// screens/expenses_list.dart
import 'package:expense_tracker/widgets/expense_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/expenses_provider.dart';
import '../widgets/expense_item.dart';
import 'add_expense.dart';

class ExpensesListScreen extends ConsumerWidget {
  const ExpensesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expensesProvider);

    final width = MediaQuery.of(context).size.width;

    final content = expenses.isEmpty
        ? const Center(child: Text("No expenses yet!"))
        : ListView.builder(
            itemCount: expenses.length,
            itemBuilder: (ctx, i) => Dismissible(
              key: ValueKey(expenses[i]),
              onDismissed: (_) {
                final removed = expenses[i];
                ref.read(expensesProvider.notifier).removeExpense(removed);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text("Expense deleted"),
                    action: SnackBarAction(
                      label: "UNDO",
                      onPressed: () {
                        ref.read(expensesProvider.notifier).addExpense(removed);
                      },
                    ),
                  ),
                );
              },
              child: ExpenseItem(expenses[i]),
            ),
          );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
            ),
          ),
        ],
      ),
      body: width < 600
          ? Column(
              children: [
                const ExpensesChart(),
                Expanded(child: content),
              ],
            )
          : Row(
              children: [
                Expanded(child: const ExpensesChart()),
                Expanded(child: content),
              ],
            ),
    );
  }
}
