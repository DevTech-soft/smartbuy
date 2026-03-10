import '../entities/product.dart';
import '../repositories/product_repositories.dart';

class GetProductsBySubCategory {
  final ProductsRepositories productsRepositories;

  GetProductsBySubCategory(this.productsRepositories);

  Future<List<Product>> callProductsBySubCategorie(
      String subCategory, String market, int offset, int limit) async {
    return productsRepositories.getProductsBySubCategory(
        subCategory, market, limit, offset);
  }
}
