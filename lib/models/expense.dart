// models/expense.dart
import 'package:flutter/material.dart';

enum Category { food, leisure, travel, work }

class Expense {
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });
}

const categoryIcons = {
  Category.food: Icons.fastfood,
  Category.leisure: Icons.movie,
  Category.travel: Icons.flight,
  Category.work: Icons.work,
};
