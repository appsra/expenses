import 'package:expenses/expense.dart';

int totalForMonth(List<Expense> expenses, int year, int month) {
  var total = 0;
  for (final expense in expenses) {
    final date = expense.date;
    if (date.year == year && date.month == month) {
      total = total + expense.cents;
    }
  }
  return total;
}

Map<String, int> totalsByCategory(List<Expense> expenses) {
  final totals = <String, int>{};
  for (final expense in expenses) {
    final category = expense.category;
    totals[category] = (totals[category] ?? 0) + expense.cents;
  }
  return totals;
}
