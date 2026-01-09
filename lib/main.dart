import 'package:flutter/material.dart';
import "package:expense_tracker/screen/expense_app.dart";

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(body: Center(child: ExpenseApp())),
    ),
  );
}
