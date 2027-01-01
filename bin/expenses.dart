import 'package:expenses/money.dart';
import 'package:expenses/totals.dart';

void main() {
  final List<Map<String, dynamic>> expenses = [
    {
      'title': 'Coffee beans',
      'cents': 1250,
      'date': DateTime(2026, 12, 15),
      'category': 'Food',
    },
    {
      'title': 'Train ticket',
      'cents': 1840,
      'date': DateTime(2026, 12, 16),
      'category': 'Transport',
    },
    {
      'title': 'Lunch',
      'cents': 960,
      'date': DateTime(2026, 12, 17),
      'category': 'Food',
    },
    {
      'title': '',
      'cents': 500,
      'date': DateTime(2026, 12, 18),
      'category': 'Food',
    },
    {
      'title': 'Notebook',
      'cents': 700,
      'date': DateTime(2027, 1, 4),
      'category': 'Supplies',
    },
  ];
  final valid = expenses.where(isValidExpense).toList();

  var total = 0;
  var biggest = 0;
  var biggestTitle = '';
  for (final expense in valid) {
    printExpense(expense['title'], expense['cents'], expense['date']);
    final int cents = expense['cents'];
    total = total + cents;
    if (cents > biggest) {
      biggest = cents;
      biggestTitle = expense['title'];
    }
  }
  print('Total ${formatCents(total)}');
  print('${expenses.length - valid.length} to check');
  print('Most expensive, $biggestTitle ${formatCents(biggest)}');

  print('December ${formatCents(totalForMonth(valid, 2026, 12))}');
  for (final entry in totalsByCategory(valid).entries) {
    print('${entry.key} ${formatCents(entry.value)}');
  }
}

void printExpense(String title, int amountCents, DateTime date) {
  final day = '${date.year}-${date.month}-${date.day}';
  print('$title cost ${formatCents(amountCents)} on $day');
}

bool isValidExpense(Map<String, dynamic> expense) {
  if (expense['title'].isEmpty) {
    return false;
  }
  if (expense['cents'] == 0) {
    return false;
  }
  return true;
}
