import "package:intl/intl.dart";

final formatter = DateFormat("dd-MM-yyyy HH:mm");

enum Categoria { necessaria, voluta }

class Expense {
  Expense(this.descrizione, this.importo, this.data, this.cat);

  final String descrizione;
  final double importo;
  final DateTime data;
  final Categoria cat;

  String get formattedDate {
    return formatter.format(data);
  }
}
