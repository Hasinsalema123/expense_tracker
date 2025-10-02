// widgets/expense_item.dart
import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseItem extends StatelessWidget {
  final Expense expense;
  const ExpenseItem(this.expense, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(expense.title),
        subtitle: Text(
            "\$${expense.amount.toStringAsFixed(2)} - ${expense.date.toLocal().toString().split(' ')[0]}"),
        trailing: Icon(categoryIcons[expense.category]),
      ),
    );
  }
}
