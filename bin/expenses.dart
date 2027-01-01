void main() {
  final title = 'Coffee beans';
  final amountCents = 1250;

  final amount = (amountCents / 100).toStringAsFixed(2);

  print('$title cost \$$amount');
}
