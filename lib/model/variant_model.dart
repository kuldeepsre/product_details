class Variant {
  final String id;
  final String color;
  final String size;
  final double price;
  final int stock;
  final String image;

  Variant({
    required this.id,
    required this.color,
    required this.size,
    required this.price,
    required this.stock,
    required this.image,
  });

  bool get isInStock => stock > 0;
}