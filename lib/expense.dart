import 'package:expenses/category.dart';

class Expense {
  final String title;
  final int cents;
  final DateTime date;
  final Category category;
  final String? note;

  Expense({
    required this.title,
    required this.cents,
    required this.date,
    required this.category,
    this.note,
  });
}
