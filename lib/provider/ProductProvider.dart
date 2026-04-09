import 'package:flutter/cupertino.dart';

import '../model/product_model.dart';
import '../model/variant_model.dart';
import '../repo/product_repository.dart';
import '../variant_resolver.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository repository;

  ProductProvider(this.repository);

  Product? _product;
  Variant? _selectedVariant;

  String? selectedColor;
  String? selectedSize;

  Product? get product => _product;
  Variant? get selectedVariant => _selectedVariant;

  Future<void> loadProduct() async {
    _product = await repository.fetchProduct();

    // Default: Red + S
    selectedColor = _product!.colors.first;
    selectedSize = _product!.sizes.first;

    _resolveVariant();
  }

  void selectColor(String color) {
    selectedColor = color;

    // Check valid sizes
    final validSizes = VariantResolver.availableSizes(
      _product!.variants,
      color,
    );

    if (!validSizes.contains(selectedSize)) {
      selectedSize = validSizes.first;
    }

    _resolveVariant();
  }

  void selectSize(String size) {
    selectedSize = size;

    final validColors = VariantResolver.availableColors(
      _product!.variants,
      size,
    );

    if (!validColors.contains(selectedColor)) {
      selectedColor = validColors.first;
    }

    _resolveVariant();
  }

  void _resolveVariant() {
    _selectedVariant = VariantResolver.resolve(
      variants: _product!.variants,
      color: selectedColor!,
      size: selectedSize!,
    );

    notifyListeners();
  }

  bool isOptionAvailable(String color, String size) {
    return _product!.variants.any(
          (v) => v.color == color && v.size == size,
    );
  }
}