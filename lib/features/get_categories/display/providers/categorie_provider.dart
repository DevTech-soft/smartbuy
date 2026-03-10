import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:smartbuy/features/get_categories/data/dataSources/remote_data_sources.dart';
import 'package:smartbuy/features/get_categories/data/repositories/categorie_repositorie_impl.dart';
import 'package:smartbuy/features/get_categories/domain/entities/basket.dart';
import 'package:smartbuy/features/get_categories/domain/entities/category.dart';
import 'package:smartbuy/features/get_categories/domain/use_cases/get_basket.dart';
import 'package:smartbuy/features/get_categories/domain/use_cases/get_categories.dart';

class CategorieProvider with ChangeNotifier {
  List<Categorie> categories = [];
  List<Basket> basketRec = [];
  List<Basket> otherBasket = [];

  Future<void> getCategories(String accessToken) async {
    try {
      CategorieRepositorieImpl categorieRepositorieImpl =
          CategorieRepositorieImpl(
              CategorieRemoteDataSourcesImpl(accessToken: accessToken));
      final categorieList =
          await GetCategories(categorieRepositorieImpl).call();
      categories = categorieList;
      notifyListeners();
    } catch (e) {
      log('algo salio mal $e');
    }
  }

  Future<List<Basket>> getBaskets(String accessToken, String market) async {
    try {
      CategorieRepositorieImpl repositorieImpl = CategorieRepositorieImpl(
          CategorieRemoteDataSourcesImpl(accessToken: accessToken));
      final basketsList = await GetBasket(repositorieImpl).call(market);
      basketRec = basketsList;
      notifyListeners();
    } catch (e) {
      log('algo salio mas baskets: error: $e');
    }
    return basketRec;
  }

  Future<List<Basket>> getOtherBaskets(
      String accessToken, String market) async {
    try {
      CategorieRepositorieImpl repositorieImpl = CategorieRepositorieImpl(
          CategorieRemoteDataSourcesImpl(accessToken: accessToken));
      final basketsList = await GetBasket(repositorieImpl).call(market);
      otherBasket = basketsList;
      notifyListeners();
    } catch (e) {
      log('algo salio mas baskets: error: $e');
    }
    return otherBasket;
  }
}
