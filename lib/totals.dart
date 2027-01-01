int totalForMonth(List<Map<String, dynamic>> expenses, int year, int month) {
  var total = 0;
  for (final expense in expenses) {
    final DateTime date = expense['date'];
    if (date.year == year && date.month == month) {
      final int cents = expense['cents'];
      total = total + cents;
    }
  }
  return total;
}
