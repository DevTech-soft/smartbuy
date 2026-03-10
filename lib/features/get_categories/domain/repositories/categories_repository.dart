import 'package:smartbuy/features/get_categories/domain/entities/basket.dart';

import '../entities/category.dart';

abstract class CategoryRepositorie {
  Future<List<Categorie>> getCategories();
  Future<List<Basket>> getBasket(String market);
}
