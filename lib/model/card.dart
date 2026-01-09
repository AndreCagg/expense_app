import "package:flutter/material.dart";

class CustomCard extends StatelessWidget {
  CustomCard({super.key, required this.descrizione, required this.spesa});
  final String descrizione;
  final double spesa;

  @override
  Widget build(BuildContext ctx) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        splashColor: Colors.blue.withAlpha(30),
        onTap: () {},
        child: SizedBox(
          width: 300,
          height: 70,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text(descrizione), Text("${spesa}")],
            ),
          ),
        ),
      ),
    );
  }
}
