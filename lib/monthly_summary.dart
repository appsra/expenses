import 'package:expenses/category.dart';
import 'package:expenses/expense.dart';
import 'package:expenses/totals.dart';

class MonthlySummary {
  final int year;
  final int month;
  final int totalCents;

  // This month minus the month before. Below zero means less was spent.
  final int changeCents;

  // Null when nothing was spent in the month.
  final Category? topCategory;

  MonthlySummary({
    required this.year,
    required this.month,
    required this.totalCents,
    required this.changeCents,
    required this.topCategory,
  });
}

MonthlySummary summarizeMonth(List<Expense> expenses, int year, int month) {
  final total = totalForMonth(expenses, year, month);

  // The month before January is December of the year before.
  var previousYear = year;
  var previousMonth = month - 1;
  if (previousMonth == 0) {
    previousMonth = 12;
    previousYear = year - 1;
  }
  final previousTotal = totalForMonth(expenses, previousYear, previousMonth);

  final inMonth = <Expense>[];
  for (final expense in expenses) {
    final date = expense.date;
    if (date.year == year && date.month == month) {
      inMonth.add(expense);
    }
  }

  // Go through the categories in order, so a tie goes to the first one.
  final totals = totalsByCategory(inMonth);
  Category? topCategory;
  for (final category in Category.values) {
    final categoryTotal = totals[category];
    if (categoryTotal == null) {
      continue;
    }
    if (topCategory == null || categoryTotal > totals[topCategory]!) {
      topCategory = category;
    }
  }

  return MonthlySummary(
    year: year,
    month: month,
    totalCents: total,
    changeCents: total - previousTotal,
    topCategory: topCategory,
  );
}
