import 'package:expenses/money.dart';

void main() {
  final title = 'Coffee beans';
  final amountCents = 1250;
  final date = DateTime(2026, 12, 15);

  final secondTitle = 'Train ticket';
  final secondCents = 1840;
  final secondDate = DateTime(2026, 12, 16);

  final totalCents = amountCents + secondCents;

  printExpense(title, amountCents, date);
  printExpense(secondTitle, secondCents, secondDate);
  print('Total ${formatCents(totalCents)}');
  print('Refund ${formatCents(-340)}');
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
