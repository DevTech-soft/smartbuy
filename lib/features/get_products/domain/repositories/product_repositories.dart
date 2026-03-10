import '../entities/product.dart';

abstract class ProductsRepositories {
  Future<List<Product>> getProductsByPage({int limit = 10, int offset = 0});

  Future<List<Product>> getProductsByCategory(String categorySmartbuy);
  Future<List<Product>> getProductsBySubCategory(
      String subCategory, String market, int offset, int limit);
}
