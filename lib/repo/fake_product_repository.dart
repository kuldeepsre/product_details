import 'package:online_shop/repo/product_repository.dart';

import '../model/product_model.dart';
import '../model/variant_model.dart';

class FakeProductRepository implements ProductRepository {
  @override
  Future<Product> fetchProduct() async {
    await Future.delayed(Duration(milliseconds: 300));

    return Product(
      id: "1",
      name: "Demo T-Shirt",
      colors: ["Red", "Blue"],
      sizes: ["S", "M"],
      variants: [
        Variant(id: "V1", color: "Red", size: "S", price: 499, stock: 10,
            image: "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp"),

        Variant(id: "V2", color: "Red", size: "M", price: 549, stock: 0,
            image: "https://cdn.dummyjson.com/product-images/beauty/eyeshadow-palette-with-mirror/1.webp"),

        Variant(id: "V3", color: "Blue", size: "S", price: 520, stock: 6,
            image: "https://cdn.dummyjson.com/product-images/beauty/powder-canister/1.webp"),
        // Blue + M DOES NOT EXIST
      ],
    );
  }
}