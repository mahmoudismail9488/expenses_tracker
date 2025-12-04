import 'package:expenses_app/widgets/chart/chart.dart';
import 'package:expenses_app/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import 'package:expenses_app/models/expense.dart';
import "package:expenses_app/widgets/expenses_list/expenses_list.dart";

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> myExpenses = [
    Expense(
        title: "Flutter Course",
        amount: 19.99,
        date: DateTime.now(),
        category: Category.work),
    Expense(
        title: "Cenima",
        amount: 15.99,
        date: DateTime.now(),
        category: Category.leisure)
  ];

  void openModal() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewExpense(onAddExpense: addNewExpense),
    );
  }

  void addNewExpense(Expense newExpense) {
    setState(() {
      myExpenses.add(newExpense);
    });
  }

  void removeExpense(Expense expense) {
    final expenseIndex = myExpenses.indexOf(expense);
    setState(() {
      myExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: Duration(seconds: 3),
      content: Text("Item Removed!"),
      action: SnackBarAction(
          label: "Undo",
          onPressed: () {
            setState(() {
              myExpenses.insert(expenseIndex, expense);
            });
          }),
    ));
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    Widget mainContent = Center(
      child: Text("No Expenses yet\n add yours Now!"),
    );
    if (myExpenses.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: myExpenses,
        removeExpense: removeExpense,
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text("Expenses Tracker"),
        centerTitle: false,
        actions: [
          IconButton(onPressed: openModal, icon: Icon(Icons.add)),
        ],
      ),
      body: width < 600
          ? Column(
              children: [
                Chart(expenses: myExpenses),
                Expanded(
                  child: mainContent,
                ),
              ],
            )
          : Row(
              children: [
                Expanded(child: Chart(expenses: myExpenses)),
                Expanded(
                  child: mainContent,
                ),
              ],
            ),
    );
  }
}
