import "package:flutter/material.dart";
import "package:expense_tracker/data_model/expense.dart";

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.descrizione,
    required this.spesa,
    required this.data,
    required this.categoria,
  });
  final String descrizione;
  final double spesa;
  final String data;
  final Categoria categoria;

  @override
  Widget build(BuildContext ctx) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        splashColor: Colors.blue.withAlpha(30),
        onTap: () {},
        child: SizedBox(
          width: 300,
          height: 80,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(descrizione),
                Padding(
                  padding: EdgeInsetsGeometry.only(left: 30, right: 30),
                  child: Row(
                    children: [
                      Text("\€${spesa}"),
                      Spacer(),
                      Text("${categoria.name}"),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(
                    right: 30,
                    top: 10,
                    bottom: 5,
                  ),
                  child: Row(
                    children: [Spacer(), Icon(Icons.alarm), Text("${data}")],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
