import 'package:smartbuy/features/get_categories/domain/entities/basket.dart';

class BasketModel extends Basket {
  BasketModel({
    required super.name,
    required super.image,
    required super.products,
    required super.market,
  });

  factory BasketModel.fromMap(Map<String, dynamic> map) {
    return BasketModel(
        name: map['name'],
        image: map['image_url'],
        products: map['products'],
        market: map['place_name']);
  }
}
