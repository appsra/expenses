String formatCents(int cents) {
  // A refund is below zero, so put the minus sign first and format the rest.
  if (cents < 0) {
    return '-${formatCents(-cents)}';
  }
  final dollars = (cents / 100).toStringAsFixed(2);
  return '\$$dollars';
}
