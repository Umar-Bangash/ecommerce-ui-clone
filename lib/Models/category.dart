class ShopCategory {
  final String categoryImagePath;
  final String categoryName;

  ShopCategory({
    required this.categoryImagePath,
    required this.categoryName,
  });
}

List<ShopCategory> shopModel = [
  ShopCategory(
      categoryImagePath: 'lib/images/beauty.png', categoryName: 'beauty'),
  ShopCategory(
      categoryImagePath: 'lib/images/fashion.png', categoryName: 'Fashion'),
  ShopCategory(categoryImagePath: 'lib/images/kid.png', categoryName: 'Kids'),
  ShopCategory(categoryImagePath: 'lib/images/men.png', categoryName: 'Mens'),
  ShopCategory(
      categoryImagePath: 'lib/images/women.png', categoryName: 'Womens'),
];
