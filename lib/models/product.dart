class Product {
  final String id;
  final String name;
  final double price;
  final String category;
  final String? imageUrl;
  final int iconCodePoint;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.imageUrl,
    required this.iconCodePoint,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get lineTotal => product.price * quantity;
}