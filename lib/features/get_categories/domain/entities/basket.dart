import 'package:smartbuy/features/get_products/domain/entities/product.dart';

class Basket {
  final String name;
  final String image;
  final List<dynamic> products;
  final String market;

  Basket({
    required this.name,
    required this.image,
    required this.products,
    required this.market,
  });
}
