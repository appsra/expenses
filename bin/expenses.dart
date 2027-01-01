void main() {
  final title = 'Coffee beans';
  final amountCents = 1250;
  final date = DateTime(2026, 12, 15);

  final amount = (amountCents / 100).toStringAsFixed(2);
  final day = '${date.year}-${date.month}-${date.day}';

  print('$title cost \$$amount on $day');
}
