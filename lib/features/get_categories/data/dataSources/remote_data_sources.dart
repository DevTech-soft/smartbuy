import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:smartbuy/core/config/constants/enviroment.dart';
import 'package:smartbuy/features/get_categories/data/models/basket.dart';
import 'package:smartbuy/features/get_categories/domain/entities/basket.dart';

import '../../domain/entities/category.dart';
import '../models/categorie.dart';

abstract class CategorieRemoteDataSources {
  Future<List<Categorie>> getCategories();
  Future<List<Basket>> getBasket(String market);
}

class CategorieRemoteDataSourcesImpl implements CategorieRemoteDataSources {
  late final Dio dio;
  final String accessToken;

  CategorieRemoteDataSourcesImpl({required this.accessToken})
      : dio = Dio(BaseOptions(
            baseUrl: Environment.apiUrl,
            // 'https://backend-smart-e4d0971b2bec.herokuapp.com/api',
            headers: {'Authorization': 'Bearer $accessToken'}));

  @override
  Future<List<CategorieModel>> getCategories() async {
    final response = await dio.get<List>('api/get/categories');
    final List<CategorieModel> categories = [];
    for (var category in response.data ?? []) {
      categories.add(CategorieModel.fromMap(category));
    }
    log(categories.length.toString());
    return categories;
  }

  @override
  Future<List<Basket>> getBasket(String market) async {
    final List<BasketModel> baskets = [];
    final response = await dio.get<List>('api/get/get-baskets/$market');
    if (response.statusCode == 200) {
      for (var basket in response.data ?? []) {
        baskets.add(BasketModel.fromMap(basket));
      }
    }
    return baskets;
  }
}
