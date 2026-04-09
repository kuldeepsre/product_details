import 'package:online_shop/model/variant_model.dart';

class Product {
  final String id;
  final String name;
  final List<String> colors;
  final List<String> sizes;
  final List<Variant> variants;

  Product({
    required this.id,
    required this.name,
    required this.colors,
    required this.sizes,
    required this.variants,
  });
}