import 'package:flutter/material.dart';
import 'package:expenses_app/models/expense.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});
  final void Function(Expense expense) onAddExpense;
  @override
  State<StatefulWidget> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense> {
  final titleController = TextEditingController();
  final amoutController = TextEditingController();
  DateTime? selectedDate;
  Category selectedCategory = Category.leisure;
  void presentDatePicker() async {
    final now = DateTime.now();
    final pickerDate = await showDatePicker(
        context: context,
        firstDate: DateTime(now.year - 1, now.month, now.day),
        lastDate: now);
    setState(() {
      selectedDate = pickerDate;
    });
  }

  void addNewExpense() {
    final enterAmount = double.tryParse(amoutController.text);
    final amountIsValid = enterAmount == null || enterAmount <= 0;
    if (titleController.text.trim().isEmpty ||
        amountIsValid ||
        selectedDate == null) {
      //error
      showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
                title: Text("Invalid Input"),
                content: Text("Please make sure every input is not empty..."),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                      },
                      child: Text("Ok"))
                ],
              ));
      return;
    }
    widget.onAddExpense(Expense(
        title: titleController.text.trim(),
        amount: enterAmount,
        date: selectedDate!,
        category: selectedCategory));
    Navigator.pop(context);
  }

  @override
  void dispose() {
    amoutController.dispose();
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomOverlaySpace = MediaQuery.of(context).viewInsets.bottom;
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 48, 16, bottomOverlaySpace + 16),
          child: Column(spacing: 16, children: [
            TextField(
              controller: titleController,
              maxLength: 50,
              decoration: InputDecoration(
                label: Text("Title"),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 32,
              children: [
                Expanded(
                  child: TextField(
                    controller: amoutController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                        label: Text("Amount"), prefix: Text("\$")),
                  ),
                ),
                Expanded(
                    child: Row(
                  spacing: 4,
                  children: [
                    Text(selectedDate == null
                        ? "No Date"
                        : formatter.format(selectedDate!)),
                    IconButton(
                        onPressed: presentDatePicker,
                        icon: Icon(Icons.calendar_month))
                  ],
                ))
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton(
                    value: selectedCategory,
                    items: Category.values
                        .map((ele) => DropdownMenuItem(
                            value: ele, child: Text(ele.name.toUpperCase())))
                        .toList(),
                    onChanged: (value) {
                      if (value == null) {
                        return;
                      }
                      setState(() {
                        selectedCategory = value;
                      });
                    }),
                Row(
                  children: [
                    TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel")),
                    ElevatedButton(
                        onPressed: () {
                          addNewExpense();
                        },
                        child: Text("Submit")),
                  ],
                )
              ],
            )
          ]),
        ),
      ),
    );
  }
}
