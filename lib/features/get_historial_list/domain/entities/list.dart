class ShoppingList {
  final String userid;
  final String marketName;
  final String marketAddress;
  final List<dynamic> productsList;
  final int price;

  ShoppingList(
      {required this.userid,
      required this.marketName,
      required this.marketAddress,
      required this.productsList,
      required this.price});

  // Map<String, dynamic> toJson() {
  //   return {
  //     'user_id': userid,
  //     'marketName': marketName,
  //     'marketAddress': marketAddress,
  //     'products': products,
  //     'price': price
  //   };
  // }

  // factory ShoppingList.fromJson(Map<String, dynamic> json) {
  //   return ShoppingList(
  //       userid: json['user_id'],
  //       marketName: json['marketName'],
  //       marketAddress: json['marketAddress'],
  //       products: json['products'],
  //       price: json['price']);
  // }
}
