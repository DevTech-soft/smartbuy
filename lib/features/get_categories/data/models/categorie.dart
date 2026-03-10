import 'package:smartbuy/core/config/constants/enviroment.dart';
import 'package:smartbuy/features/get_categories/domain/entities/category.dart';

class CategorieModel extends Categorie {
  CategorieModel({
    required super.id,
    required super.name,
    required super.image1,
    required super.subCategories,
  });

  factory CategorieModel.fromMap(Map<String, dynamic> map) {
    return CategorieModel(
      id: map['id'],
      name: map['name'],
      image1: map['image'] != null && map['image'].toString().startsWith('http')
          ? map['image'].toString()
          : '${Environment.apiUrl}/get/imgs/${map['image']}',
      subCategories: map['subCategories'],
    );
  }

  static getImageUrl(String image) {
    if (image.isNotEmpty) {
      return '${Environment.apiUrl}/get/imgs/$image';
      // 'https://backend-smart-e4d0971b2bec.herokuapp.com/api/get/imgs/$image';
      // getImageUrl(map['image']
    }
    return '';
  }
}
