import 'package:smartbuy/features/get_categories/domain/repositories/categories_repository.dart';

import '../entities/category.dart';

class GetCategories {
  final CategoryRepositorie categoryRepositorie;

  GetCategories(this.categoryRepositorie);
  Future<List<Categorie>> call() async {
    return categoryRepositorie.getCategories();
  }
}
