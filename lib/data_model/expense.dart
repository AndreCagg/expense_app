enum Categoria { necessarie, dovute }

class Expense {
  Expense(this.descrizione, this.importo, this.data, this.cat);

  final String descrizione;
  final double importo;
  final DateTime data;
  final Categoria cat;
}
