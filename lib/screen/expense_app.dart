import "package:flutter/material.dart";
import "package:expense_tracker/model/card.dart";

class ExpenseApp extends StatefulWidget {
  const ExpenseApp({super.key});

  @override
  State<ExpenseApp> createState() {
    return _ExpenseAppState();
  }
}

class _ExpenseAppState extends State<ExpenseApp> {
  @override
  Widget build(BuildContext ctx) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomCard(descrizione: "prova descrizione", spesa: 0),
        Text("lista spese"),
      ],
    );
  }
}
