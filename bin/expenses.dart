void main() {
  final title = 'Coffee beans';
  final amountCents = 1250;
  final date = DateTime(2026, 12, 15);

  final secondTitle = 'Train ticket';
  final secondCents = 1840;

  final amount = (amountCents / 100).toStringAsFixed(2);
  final day = '${date.year}-${date.month}-${date.day}';
  final secondAmount = (secondCents / 100).toStringAsFixed(2);

  final totalCents = amountCents + secondCents;
  final total = (totalCents / 100).toStringAsFixed(2);

  print('$title cost \$$amount on $day');
  print('$secondTitle cost \$$secondAmount');
  print('Total \$$total');
}
