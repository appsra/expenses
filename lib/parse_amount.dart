int? parseAmount(String text) {
  final parts = text.trim().split('.');
  var cents = '00';
  if (parts.length > 1) {
    cents = parts[1];
  }
  return int.tryParse(parts[0] + cents);
}
