import 'package:smartbuy/features/get_categories/data/dataSources/remote_data_sources.dart';
import 'package:smartbuy/features/get_categories/domain/entities/basket.dart';
import 'package:smartbuy/features/get_categories/domain/entities/category.dart';
import 'package:smartbuy/features/get_categories/domain/repositories/categories_repository.dart';

class CategorieRepositorieImpl implements CategoryRepositorie {
  final CategorieRemoteDataSources categorieRemoteDataSources;

  CategorieRepositorieImpl(this.categorieRemoteDataSources);
  @override
  Future<List<Categorie>> getCategories() {
    return categorieRemoteDataSources.getCategories();
  }

  @override
  Future<List<Basket>> getBasket(String market) {
    return categorieRemoteDataSources.getBasket(market);
  }
}
