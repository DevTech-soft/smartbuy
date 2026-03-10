import 'package:smartbuy/features/get_categories/domain/entities/basket.dart';
import 'package:smartbuy/features/get_categories/domain/repositories/categories_repository.dart';

class GetBasket {
  final CategoryRepositorie repositorie;

  GetBasket(this.repositorie);

  Future<List<Basket>> call(String market) {
    return repositorie.getBasket(market);
  }
}
