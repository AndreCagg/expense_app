import "package:expense_tracker/data_model/expense.dart";
import "package:expense_tracker/assets/expenses.dart";
import "package:flutter/material.dart";
import "package:intl/intl.dart";

final formatter = DateFormat("dd/MM/yyyy");

class AddExpenseModal extends StatefulWidget {
  const AddExpenseModal(this.updateSpese, {super.key});
  final void Function(List<Expense>) updateSpese;

  State<AddExpenseModal> createState() {
    return _AddExpenseModalState();
  }
}

class _AddExpenseModalState extends State<AddExpenseModal> {
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? selectedDate;
  String? catValue;

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _showDatePicker() async {
    await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1980, 1, 1),
      lastDate: DateTime(2100, 1, 1),
    ).then((value) {
      setState(() {
        selectedDate = value;
      });
    });
  }

  void _submitExpense() {
    double? amount = double.tryParse(_amountController.text);

    bool invalidDescription = _descriptionController.text.trim() == "";
    bool invalidAmount = (amount == null) || (amount < 0);
    bool invalidSelectedDate = selectedDate == null;
    bool invalidCatValue = catValue == null;

    if (invalidDescription ||
        invalidAmount ||
        invalidSelectedDate ||
        invalidCatValue) {
      showDialog(
        context: context,
        builder: (BuildContext ctx) {
          return AlertDialog(
            title: Text("Dati non validi"),
            content: Text(
              "Hai inserito una o più informazioni non valide.\nAssicurati di:\n- Inserire la descrizione\n- inserire un importo maggiore di 0\n- Inserire una data\n- Inserire una categoria",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Ok"),
              ),
            ],
          );
        },
      );
    } else {
      spese.add(
        Expense(
          _descriptionController.text,
          amount,
          selectedDate!,
          Categoria.values.firstWhere((e) {
            return e.name == catValue;
          }),
        ),
      );

      widget.updateSpese(spese);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext ctx) {
    return Padding(
      padding: EdgeInsetsGeometry.all(30),
      child: Column(
        children: [
          TextField(
            controller: _descriptionController,
            maxLength: 20,
            decoration: InputDecoration(label: Text("Descrizione")),
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(bottom: 40),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      label: Text("Importo"),
                      prefixText: "\€ ",
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        selectedDate == null
                            ? "Seleziona data"
                            : formatter.format(selectedDate!),
                      ),
                      IconButton(
                        onPressed: _showDatePicker,
                        icon: Icon(Icons.calendar_month),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Row(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(right: 20),
                child: DropdownButton(
                  value: catValue,
                  items: Categoria.values.map((v) {
                    return DropdownMenuItem(
                      value: v.name,
                      child: Text(v.name.toString()),
                    );
                  }).toList(),
                  onChanged: (v) {
                    setState(() {
                      catValue = v;
                    });
                  },
                ),
              ),
              Spacer(),
              FilledButton.tonal(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Annulla"),
              ),
              SizedBox(width: 20),
              FilledButton(onPressed: _submitExpense, child: Text("Inserisci")),
            ],
          ),
        ],
      ),
    );
  }
}
