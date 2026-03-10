import 'package:smartbuy/features/get_products/domain/repositories/product_repositories.dart';

import '../entities/product.dart';

class GetProducts {
  final ProductsRepositories productsRepositories;

  GetProducts(this.productsRepositories);

  Future<List<Product>> call() async {
    return productsRepositories.getProductsByPage();
  }
}
