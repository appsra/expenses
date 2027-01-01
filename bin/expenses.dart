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
  ];

  var total = 0;
  for (final expense in expenses) {
    printExpense(expense['title'], expense['cents'], expense['date']);
    final int cents = expense['cents'];
    total = total + cents;
  }
  print('Total ${formatCents(total)}');
}

void printExpense(String title, int amountCents, DateTime date) {
  if (isValidExpense(title, amountCents)) {
    final day = '${date.year}-${date.month}-${date.day}';
    print('$title cost ${formatCents(amountCents)} on $day');
  } else {
    print('Please check this expense');
  }
}

bool isValidExpense(String title, int amountCents) {
  if (title.isEmpty) {
    return false;
  }
  if (amountCents == 0) {
    return false;
  }
  return true;
}
