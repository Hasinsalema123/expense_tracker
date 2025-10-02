// screens/add_expense.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import '../providers/expenses_provider.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  Category _selectedCategory = Category.food;
  DateTime _selectedDate = DateTime.now();

  void _submit() {
    if (_titleController.text.isEmpty || _amountController.text.isEmpty) return;

    final newExpense = Expense(
      title: _titleController.text,
      amount: double.parse(_amountController.text),
      date: _selectedDate,
      category: _selectedCategory,
    );

    ref.read(expensesProvider.notifier).addExpense(newExpense);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Expense"),backgroundColor: Colors.purple.shade50,),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 50),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: InputDecoration(labelText: "Title",border: OutlineInputBorder(borderRadius: BorderRadius.circular(30) ))),SizedBox(height: 30,),
            TextField(controller: _amountController, keyboardType: TextInputType.number, decoration:  InputDecoration(labelText: "Amount",border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)))),SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                DropdownButton<Category>(
                  value: _selectedCategory,
                  items: Category.values.map((cat) {
                    return DropdownMenuItem(value: cat, child: Text(cat.name.toUpperCase()));
                  }).toList(),
                  onChanged: (value) => setState(() => _selectedCategory = value!),
                ),
                SizedBox(width: 10,),
                IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() => _selectedDate = picked);
                    }
                  },
                ),
                Text("${_selectedDate.toLocal()}".split(' ')[0]),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text("Submit Expense")),
          ],
        ),
      ),
      backgroundColor: Colors.grey.shade100,
    );
  }
}
