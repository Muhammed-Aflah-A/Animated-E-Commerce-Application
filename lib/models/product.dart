class Product {
  final int id;
  final String name;
  final double price;
  final String image;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });
  String get formattedPrice => '₹${price.toStringAsFixed(0)}';
  String get heroTag => 'product-$id';
}
