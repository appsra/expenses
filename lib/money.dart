String formatCents(int cents) {
  final dollars = (cents / 100).toStringAsFixed(2);
  return '\$$dollars';
}
