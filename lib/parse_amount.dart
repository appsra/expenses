int? parseAmount(String text) {
  final parts = text.trim().split('.');
  var cents = '00';
  if (parts.length > 1) {
    cents = parts[1].padRight(2, '0');
  }
  if (cents.length > 2) {
    return null;
  }
  if (parts.length > 2) {
    return null;
  }
  final amount = int.tryParse(parts[0] + cents);
  if (amount == 0) {
    return null;
  }
  return amount;
}
