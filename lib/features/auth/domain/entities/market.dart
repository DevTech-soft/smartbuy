class Market {
  final String id;
  final String name;
  final String address;
  final String comune;
  final String region;
  String? imgs;
  final String latitude;
  final String longitude;

  Market({
    required this.id,
    required this.name,
    required this.address,
    required this.comune,
    required this.region,
    required this.imgs,
    required this.latitude,
    required this.longitude,
  });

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

  factory Market.fromJson(Map<String, dynamic> map) {
    return Market(
        id: map['id'],
        name: map['placeName'],
        address: map['address'],
        comune: map['commune'],
        region: map['region'],
        imgs: map['imgs'],
        latitude: map['latitude'],
        longitude: map['longitude']);
  }
}
