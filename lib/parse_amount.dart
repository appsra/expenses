int? parseAmount(String text) {
  var amount = text.trim();
  if (amount.startsWith('\$')) {
    amount = amount.substring(1);
  }
  final parts = amount.split('.');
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
  final result = int.tryParse(parts[0] + cents);
  if (result == 0) {
    return null;
  }
  return result;
}
