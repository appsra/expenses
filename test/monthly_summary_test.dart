import 'package:expenses/category.dart';
import 'package:expenses/expense.dart';
import 'package:expenses/monthly_summary.dart';
import 'package:test/test.dart';

Expense expense(int cents, DateTime date, [Category category = Category.food]) {
  return Expense(title: 'Test', cents: cents, date: date, category: category);
}

void main() {
  test('total counts only the chosen month', () {
    final summary = summarizeMonth(
      [
        expense(1000, DateTime(2026, 12, 1)),
        expense(250, DateTime(2026, 12, 31)),
        expense(700, DateTime(2026, 11, 30)),
        expense(900, DateTime(2025, 12, 10)),
        expense(400, DateTime(2027, 1, 1)),
      ],
      2026,
      12,
    );
    expect(summary.totalCents, 1250);
  });

  test('spending more than last month gives a positive change', () {
    final summary = summarizeMonth(
      [
        expense(1000, DateTime(2026, 11, 5)),
        expense(1500, DateTime(2026, 12, 5)),
      ],
      2026,
      12,
    );
    expect(summary.changeCents, 500);
  });

  test('spending less than last month gives a negative change', () {
    final summary = summarizeMonth(
      [
        expense(1500, DateTime(2026, 11, 5)),
        expense(1000, DateTime(2026, 12, 5)),
      ],
      2026,
      12,
    );
    expect(summary.changeCents, -500);
  });

  test('no expenses last month means there is nothing to compare with', () {
    final summary = summarizeMonth(
      [expense(1200, DateTime(2026, 12, 5))],
      2026,
      12,
    );
    expect(summary.changeCents, isNull);
  });

  test('expenses last month that add up to zero can still be compared', () {
    final summary = summarizeMonth(
      [
        expense(500, DateTime(2026, 11, 2)),
        expense(-500, DateTime(2026, 11, 3)),
        expense(1200, DateTime(2026, 12, 5)),
      ],
      2026,
      12,
    );
    expect(summary.changeCents, 1200);
  });

  test('January is compared with December of the year before', () {
    final summary = summarizeMonth(
      [
        expense(800, DateTime(2026, 12, 20)),
        expense(300, DateTime(2027, 1, 4)),
      ],
      2027,
      1,
    );
    expect(summary.totalCents, 300);
    expect(summary.changeCents, -500);
  });

  test('top category has the highest sum, not the biggest expense', () {
    final summary = summarizeMonth(
      [
        expense(600, DateTime(2026, 12, 1), Category.food),
        expense(600, DateTime(2026, 12, 2), Category.food),
        expense(1000, DateTime(2026, 12, 3), Category.transport),
      ],
      2026,
      12,
    );
    expect(summary.topCategory, Category.food);
  });

  test('top category ignores other months', () {
    final summary = summarizeMonth(
      [
        expense(5000, DateTime(2026, 11, 1), Category.health),
        expense(100, DateTime(2026, 12, 1), Category.supplies),
      ],
      2026,
      12,
    );
    expect(summary.topCategory, Category.supplies);
  });

  test('a tie goes to the category that comes first', () {
    final summary = summarizeMonth(
      [
        expense(500, DateTime(2026, 12, 1), Category.health),
        expense(500, DateTime(2026, 12, 2), Category.transport),
      ],
      2026,
      12,
    );
    expect(summary.topCategory, Category.transport);
  });

  test('an empty month has no total and no top category', () {
    final summary = summarizeMonth(
      [expense(900, DateTime(2026, 11, 1))],
      2026,
      12,
    );
    expect(summary.totalCents, 0);
    expect(summary.changeCents, -900);
    expect(summary.topCategory, isNull);
  });

  test('a refund lowers the total and its category', () {
    final summary = summarizeMonth(
      [
        expense(1000, DateTime(2026, 12, 1), Category.food),
        expense(-600, DateTime(2026, 12, 2), Category.food),
        expense(700, DateTime(2026, 12, 3), Category.transport),
      ],
      2026,
      12,
    );
    expect(summary.totalCents, 1100);
    expect(summary.topCategory, Category.transport);
  });

  test('a month with only a refund has no top category', () {
    final summary = summarizeMonth(
      [expense(-500, DateTime(2026, 12, 5))],
      2026,
      12,
    );
    expect(summary.topCategory, isNull);
  });
}
