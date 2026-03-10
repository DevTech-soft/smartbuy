import '../entities/product.dart';
import '../repositories/product_repositories.dart';

class GetProductsByCategory {
  final ProductsRepositories productsRepositories;

  GetProductsByCategory(this.productsRepositories);

  Future<List<Product>> callProductsByCategorie(String categorySmartbuy) async {
    return productsRepositories.getProductsByCategory(categorySmartbuy);
  }
}
