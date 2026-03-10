import 'package:smartbuy/features/get_products/data/data_sorurces/remote_data_sources.dart';
import 'package:smartbuy/features/get_products/domain/entities/product.dart';
import 'package:smartbuy/features/get_products/domain/repositories/product_repositories.dart';

class ProductsRepositoryImpl implements ProductsRepositories {
  final RemoteProductsDataSources dataSources;

  ProductsRepositoryImpl(this.dataSources);
  @override
  Future<List<Product>> getProductsByCategory(String categorySmartbuy) async {
    return await dataSources.getProductsByCategory(categorySmartbuy);
  }

  @override
  Future<List<Product>> getProductsByPage(
      {int limit = 10, int offset = 0}) async {
    return await dataSources.getProductsByPage();
  }

  @override
  Future<List<Product>> getProductsBySubCategory(
      String subCategory, String market, int offset, int limit) async {
    return await dataSources.getProductsBySubCategory(
        subCategory, market, limit, offset);
  }
}
