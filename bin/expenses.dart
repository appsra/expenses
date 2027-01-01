import 'package:expenses/money.dart';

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
  ];
  final valid = expenses.where(isValidExpense).toList();

  var total = 0;
  for (final expense in valid) {
    printExpense(expense['title'], expense['cents'], expense['date']);
    final int cents = expense['cents'];
    total = total + cents;
  }
  print('Total ${formatCents(total)}');
  print('${expenses.length - valid.length} to check');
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
