import 'package:expenses_app/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';
import 'package:expenses_app/models/expense.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expenses,
    required this.removeExpense,
  });

  final List<Expense> expenses;
  final void Function(Expense expense) removeExpense;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 300,
        child: ListView.builder(
            itemCount: expenses.length,
            itemBuilder: (context, index) => Dismissible(
                  background: Container(
                    color: Theme.of(context).colorScheme.error.withAlpha(200),
                    margin: EdgeInsets.symmetric(
                        horizontal:
                            Theme.of(context).cardTheme.margin!.horizontal),
                  ),
                  onDismissed: (direction) {
                    removeExpense(expenses[index]);
                  },
                  key: ValueKey(expenses[index]),
                  child: ExpenseItem(expenses[index]),
                )));
  }
}
