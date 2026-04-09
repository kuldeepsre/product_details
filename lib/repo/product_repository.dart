import '../model/product_model.dart';

abstract class ProductRepository {
  Future<Product> fetchProduct();
}