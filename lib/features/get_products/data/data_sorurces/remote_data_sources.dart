import 'package:dio/dio.dart';
import 'package:smartbuy/core/config/constants/enviroment.dart';
import 'package:smartbuy/core/errors/exceptions.dart';

import '../../domain/entities/product.dart';
import '../models/product.dart';

abstract class RemoteProductsDataSources {
  Future<List<Product>> getProductsByPage({int limit = 10, int offset = 0});

  Future<List<Product>> getProductsByCategory(String categorySmartbuy);
  Future<List<Product>> getProductsBySubCategory(
      String subCategory, String market, int offset, int limit);
}

class RemoteProductsDataSourcesImpl implements RemoteProductsDataSources {
  late final Dio dio;
  final String accessToken;

  RemoteProductsDataSourcesImpl(this.accessToken)
      : dio = Dio(BaseOptions(
            baseUrl: Environment.apiUrl,
            headers: {'Authorization': 'Bearer $accessToken'}));

  @override
  Future<List<ProductModel>> getProductsByCategory(
      String categoriaNivel1) async {
    try {
      final List<ProductModel> products = [];
      final response =
          await dio.get('api/get/products-by-category/$categoriaNivel1');

      if (response.statusCode == 200) {
        for (Map<String, dynamic> product in response.data) {
          products.add(ProductModel.fromMap(product));
        }
        return products;
      } else {
        throw ServerException(
            'Error al obtener los productos por categoría. Código de estado: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException('Error al obtener los productos por categoría: $e');
    }
  }

  @override
  Future<List<ProductModel>> getProductsByPage(
      {int limit = 10, int offset = 0}) async {
    final response =
        await dio.get<List>('api/get/products?limit=$limit&offset=$offset');
    final List<ProductModel> products = [];
    for (var product in response.data ?? []) {
      products.add(ProductModel.fromMap(product));
    }
    return products;
  }

  @override
  Future<List<Product>> getProductsBySubCategory(
      String subCategory, String market, int offset, int limit) async {
    try {
      final List<ProductModel> products = [];
      final response = await dio.get(
          'api/get/products-by-sub-category-empresa/$subCategory/$market?limit=$limit&offset=$offset');

      if (response.statusCode == 200) {
        for (Map<String, dynamic> product in response.data) {
          products.add(ProductModel.fromMap(product));
        }
        return products;
      } else {
        throw ServerException(
            'Error al obtener los productos por subcategoría. Código de estado: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException(
          'Error al obtener los productos por subcategoría: $e');
    }
  }
}
