enum Category { food, transport, supplies }

String categoryName(Category category) {
  return switch (category) {
    Category.food => 'Food',
    Category.transport => 'Transport',
    Category.supplies => 'Supplies',
  };
}
