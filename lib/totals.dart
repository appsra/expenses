import 'package:expenses/category.dart';
import 'package:expenses/expense.dart';

int totalOf(List<Expense> expenses) {
  return expenses.fold(0, (sum, expense) => sum + expense.cents);
}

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

Map<Category, int> totalsByCategory(List<Expense> expenses) {
  final totals = <Category, int>{};
  for (final expense in expenses) {
    final category = expense.category;
    totals[category] = (totals[category] ?? 0) + expense.cents;
  }
  return totals;
}
