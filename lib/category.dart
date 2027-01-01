enum Category { food, transport, supplies, health }

String categoryName(Category category) {
  return switch (category) {
    Category.food => 'Food',
    Category.transport => 'Transport',
    Category.supplies => 'Supplies',
    Category.health => 'Health',
  };
}
