import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:smartbuy/features/get_historial_list/data/models/list.dart';

import '../../../../core/config/constants/enviroment.dart';

abstract class HistorialRemoteDataSource {
  Future<void> saveHistorial(ShoppingListModel lists, String userId);
  Future<List<ShoppingListModel>> getHistorial(String userId);
}

class HistorialRemoteDataSourcesImpl implements HistorialRemoteDataSource {
  late final Dio dio;
  final String accessToken;

  HistorialRemoteDataSourcesImpl(this.accessToken) : dio = Dio(BaseOptions(
            baseUrl: Environment.apiUrl,
            // 'https://backend-smart-e4d0971b2bec.herokuapp.com/api',
            headers: {'Authorization': 'Bearer $accessToken'}));
  @override
  Future<List<ShoppingListModel>> getHistorial(String userId) async {
    try {
      final response = await dio.get('api/get/shopping-lists/$userId');
      List<ShoppingListModel> lista1 = [];
      if (response.statusCode == 200) {
        // Si la respuesta es exitosa, parsea los datos y devuelve la lista de modelos
        final List<dynamic> responseData = response.data;

        // Imprime o registra la respuesta JSON para depuración
        log('Respuesta JSON: $responseData');

        for (Map<String, dynamic> datalist in responseData) {
          lista1.add(ShoppingListModel.fromJson(datalist));
        }

        return lista1;
      } else {
        // Si la respuesta no es exitosa, manejar según sea necesario
        print(
            'Error al obtener las listas de la base de datos. Código: ${response.statusCode}');
        throw Exception('Error al obtener las listas de la base de datos');
      }
    } catch (e) {
      log('Error en la solicitud HTTP: $e');
      throw e;
    }
  }

  @override
  Future<void> saveHistorial(ShoppingListModel lists, String userId) async {
    try {
      final Map<String, dynamic> listsData = lists.toJson();
      // final Map<String, dynamic> requestBody = {"lists": listsData};
      log('Datos en remote: $listsData');
      final response = await dio.post(
        'api/get/shopping-lists/$userId',
        data: jsonEncode(listsData),
        options: Options(headers: {
          'Content-Type': 'application/json',
          // 'Authorization': 'Bearer $accessToken'
        }),
      );

      if (response.statusCode == 200) {
        log('Subida con exito');
      } else {
        // La respuesta no fue exitosa, manejar según sea necesario
        log('Error al guardar la lista en la base de datos. Código: ${response.statusCode}');
      }
    } catch (e) {
      log('Error en la solicitud HTTP: $e');
      if (e is DioException) {
        final responseData = e.response?.data;
        log('Detalles del error: $responseData');
      }
      rethrow;
    }
  }
}
