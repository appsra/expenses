void main() {
  final title = 'Coffee beans';
  final amountCents = 1250;
  final date = DateTime(2026, 12, 15);

  final secondTitle = 'Train ticket';
  final secondCents = 1840;

  final amount = formatCents(amountCents);
  final day = '${date.year}-${date.month}-${date.day}';
  final secondAmount = formatCents(secondCents);

  final totalCents = amountCents + secondCents;
  final total = formatCents(totalCents);

  print('$title cost $amount on $day');
  print('$secondTitle cost $secondAmount');
  print('Total $total');
}

String formatCents(int cents) {
  final dollars = (cents / 100).toStringAsFixed(2);
  return '\$$dollars';
}
