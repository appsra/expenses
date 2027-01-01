import 'package:expenses/expense.dart';
import 'package:expenses/money.dart';
import 'package:expenses/totals.dart';

void main() {
  final List<Expense> expenses = [
    Expense(
      title: 'Coffee beans',
      cents: 1250,
      date: DateTime(2026, 12, 15),
      category: 'Food',
    ),
    Expense(
      title: 'Train ticket',
      cents: 1840,
      date: DateTime(2026, 12, 16),
      category: 'Transport',
    ),
    Expense(
      title: 'Lunch',
      cents: 960,
      date: DateTime(2026, 12, 17),
      category: 'Food',
    ),
    Expense(
      title: '',
      cents: 500,
      date: DateTime(2026, 12, 18),
      category: 'Food',
    ),
    Expense(
      title: 'Notebook',
      cents: 700,
      date: DateTime(2027, 1, 4),
      category: 'Supplies',
    ),
  ];
  final valid = expenses.where(isValidExpense).toList();

  var total = 0;
  for (final expense in valid) {
    printExpense(expense);
    total = total + expense.cents;
  }
  print('Total ${formatCents(total)}');
  print('${expenses.length - valid.length} to check');

  print('December ${formatCents(totalForMonth(valid, 2026, 12))}');
  for (final entry in totalsByCategory(valid).entries) {
    print('${entry.key} ${formatCents(entry.value)}');
  }
}

void printExpense(Expense expense) {
  final date = expense.date;
  final day = '${date.year}-${date.month}-${date.day}';
  print('${expense.title} cost ${formatCents(expense.cents)} on $day');
}

bool isValidExpense(Expense expense) {
  if (expense.title.isEmpty) {
    return false;
  }
  if (expense.cents == 0) {
    return false;
  }
  return true;
}
