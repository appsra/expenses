import 'dart:io';

import 'package:expenses/category.dart';
import 'package:expenses/expense.dart';
import 'package:expenses/money.dart';
import 'package:expenses/monthly_summary.dart';
import 'package:expenses/parse_amount.dart';
import 'package:expenses/totals.dart';

void main() {
  final List<Expense> expenses = [
    Expense(
      title: 'Coffee beans',
      cents: 1250,
      date: DateTime(2026, 12, 15),
      category: Category.food,
    ),
    Expense(
      title: 'Train ticket',
      cents: 1840,
      date: DateTime(2026, 12, 16),
      category: Category.transport,
    ),
    Expense(
      title: 'Lunch',
      cents: 960,
      date: DateTime(2026, 12, 17),
      category: Category.food,
    ),
    Expense(
      title: '',
      cents: 500,
      date: DateTime(2026, 12, 18),
      category: Category.food,
    ),
    Expense(
      title: 'Notebook',
      cents: 700,
      date: DateTime(2027, 1, 4),
      category: Category.supplies,
      note: 'For the Dart course',
    ),
    Expense(
      title: 'Vitamins',
      cents: 1100,
      date: DateTime(2026, 12, 20),
      category: Category.health,
    ),
  ];
  final valid = expenses.where(isValidExpense).toList();

  for (final expense in valid) {
    printExpense(expense);
  }
  print('Total ${formatCents(totalOf(valid))}');
  print('${expenses.length - valid.length} to check');

  print('December ${formatCents(totalForMonth(valid, 2026, 12))}');
  for (final entry in totalsByCategory(valid).entries) {
    print('${categoryName(entry.key)} ${formatCents(entry.value)}');
  }

  printSummary(summarizeMonth(valid, 2026, 12));

  stdout.write('How much was the taxi? ');
  final typed = stdin.readLineSync() ?? '';
  final cents = parseAmount(typed);
  if (cents == null) {
    print('Please type an amount, like 4.50');
    return;
  }
  final taxi = Expense(
    title: 'Taxi',
    cents: cents,
    date: DateTime(2026, 12, 21),
    category: Category.transport,
  );
  valid.add(taxi);
  printExpense(taxi);
  print('New total ${formatCents(totalOf(valid))}');
}

void printExpense(Expense expense) {
  final date = expense.date;
  final day = '${date.year}-${date.month}-${date.day}';
  print('${expense.title} cost ${formatCents(expense.cents)} on $day');
  final note = expense.note;
  if (note != null) {
    print('  $note');
  }
}

const monthNames = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

void printSummary(MonthlySummary summary) {
  final name = monthNames[summary.month - 1];
  // Month 1 is January, so the month before it is index 11, December.
  final previousName = monthNames[(summary.month + 10) % 12];
  print('$name summary');
  print('  Total ${formatCents(summary.totalCents)}');
  final change = summary.changeCents;
  if (change == null) {
    print('  Nothing to compare with in $previousName');
  } else if (change > 0) {
    print('  ${formatCents(change)} more than $previousName');
  } else if (change < 0) {
    print('  ${formatCents(-change)} less than $previousName');
  } else {
    print('  Same as $previousName');
  }
  final topCategory = summary.topCategory;
  if (topCategory != null) {
    print('  Most spent on ${categoryName(topCategory)}');
  }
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
