import "package:flutter/material.dart";
import "package:expense_tracker/model/card.dart";
import "package:expense_tracker/assets/expenses.dart";
import "package:expense_tracker/data_model/expense.dart";
import "package:expense_tracker/data_model/tmp_expense.dart";
import "package:expense_tracker/model/add_expense_modal.dart";

class ExpenseApp extends StatefulWidget {
  const ExpenseApp({super.key});

  @override
  State<ExpenseApp> createState() {
    return _ExpenseAppState();
  }
}

class _ExpenseAppState extends State<ExpenseApp> {
  TmpExpense? _lastExpense;

  void aggiornaSpese(List<Expense> new_spese) {
    setState(() {
      spese = new_spese;
    });
  }

  void _refreshSpese() {
    setState(() {
      spese = spese;
    });
  }

  void _removeExpense(idx) {
    setLastExpense(idx, spese[idx]);
    spese.removeAt(idx);
    _refreshSpese();

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Hai rimosso una spesa"),
        action: SnackBarAction(
          label: "Annulla",
          onPressed: () {
            spese.insert(_lastExpense!.idx, _lastExpense!.e);
            _refreshSpese();
          },
        ),
      ),
    );
  }

  void setLastExpense(int idx, Expense e) {
    _lastExpense = TmpExpense(idx, e);
  }

  @override
  Widget build(BuildContext ctx) {
    Widget mainContent = Text("Nessuna spesa disponibile");

    if (spese.isNotEmpty) {
      mainContent = ListView.builder(
        itemCount: spese.length,
        itemBuilder: (BuildContext ctx, int idx) {
          return Dismissible(
            key: ValueKey(spese[idx]),
            onDismissed: (dir) {
              _removeExpense(idx);
            },
            child: Column(
              children: [
                CustomCard(
                  descrizione: spese[idx].descrizione,
                  spesa: spese[idx].importo,
                  data: spese[idx].formattedDate,
                  categoria: spese[idx].cat,
                ),
                SizedBox(height: 10),
              ],
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: _addExpense, icon: Icon(Icons.add))],
      ),
      body: Center(
        child: Column(
          children: [
            Text("grafico"),
            Expanded(
              child: Container(margin: EdgeInsets.all(40), child: mainContent),
            ),
          ],
        ),
      ),
    );
  }

  void _addExpense() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return AddExpenseModal(aggiornaSpese);
      },
    );
  }
}
