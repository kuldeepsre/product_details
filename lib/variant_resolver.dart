import 'model/variant_model.dart';

class VariantResolver {
  static Variant? resolve({
    required List<Variant> variants,
    required String color,
    required String size,
  }) {
    try {
      return variants.firstWhere(
            (v) => v.color == color && v.size == size,
      );
    } catch (_) {
      return null;
    }
  }

  static List<String> availableSizes(List<Variant> variants, String color) {
    return variants
        .where((v) => v.color == color)
        .map((e) => e.size)
        .toSet()
        .toList();
  }

  static List<String> availableColors(List<Variant> variants, String size) {
    return variants
        .where((v) => v.size == size)
        .map((e) => e.color)
        .toSet()
        .toList();
  }
}