import '../../domain/entities/market.dart';

class MarketModel extends Market {
  MarketModel(
      {required super.id,
      required super.name,
      required super.address,
      required super.comune,
      required super.region,
      required super.imgs,
      required super.latitude,
      required super.longitude});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'comune': comune,
      'region': region,
      'imgs': imgs,
      'latitude': latitude,
      'longitude': longitude
    };
  }

  factory MarketModel.fromMap(Map<String, dynamic> map) {
    return MarketModel(
        id: map['id'],
        name: map['placeName'],
        address: map['address'],
        comune: map['commune'],
        region: map['region'],
        imgs: map['imgs'],
        latitude: map['latitude'],
        longitude: map['longitude']);
  }

  // factory MarketModel.fromMap(Map<String, dynamic> map) {
  //   return MarketModel(
  //       name: map['placeName'],
  //       latitude: map['latitude'],
  //       longitude: map['logitude'],
  //       id: map['id'],
  //       address: map['address'],
  //       comune: map['comune'],
  //       region: map['region'],
  //       imgs: map['imgs']);
  // }
}
