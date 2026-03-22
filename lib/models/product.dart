class Product {
  final int id;
  final String name;
  final double price;
  final int discountPercent;
  final int stock;
  final int rating;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.discountPercent,
    required this.stock,
    required this.rating,
  });

  double get finalPrice {
    if (discountPercent <= 0) {
      return price;
    }
    return price * (1 - discountPercent / 100);
  }
}