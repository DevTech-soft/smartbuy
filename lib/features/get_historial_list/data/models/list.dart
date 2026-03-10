import '../../domain/entities/list.dart';

class ShoppingListModel extends ShoppingList {
  ShoppingListModel(
      {required super.userid,
      required super.marketName,
      required super.marketAddress,
      required super.productsList,
      required super.price});

  Map<String, dynamic> toJson() {
    return {
      'user_id': userid,
      'marketName': marketName,
      'marketAddress': marketAddress,
      'productList': productsList,
      'price': price
    };
  }

  factory ShoppingListModel.fromJson(Map<String, dynamic> json) {
    return ShoppingListModel(
        userid: json['user_id'],
        marketName: json['marketName'],
        marketAddress: json['marketAddress'],
        productsList: json['productList'],
        price: json['price']);
  }
}
