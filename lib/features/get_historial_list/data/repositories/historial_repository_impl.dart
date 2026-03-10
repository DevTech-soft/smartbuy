import 'dart:developer';

import 'package:smartbuy/features/get_historial_list/data/data_sources/remote_data_sources.dart';
import 'package:smartbuy/features/get_historial_list/data/models/list.dart';

import 'package:smartbuy/features/get_historial_list/domain/repositories/historial_list_repository.dart';

class HistorialRepositoryImpl implements HistorialListRepository {
  final HistorialRemoteDataSource remoteDataSource;

  HistorialRepositoryImpl({required this.remoteDataSource});
  @override
  Future<List<ShoppingListModel>?> getHistorial(String userId) async {
    try {
      return await remoteDataSource.getHistorial(userId);
    } catch (e) {
      log('error repositoryImpl get: $e');
    }
    return null;
  }

  @override
  Future<void> saveList(ShoppingListModel lists, String userId) async {
    try {
      return await remoteDataSource.saveHistorial(lists, userId);
    } catch (e) {
      log('error repositoryImpl save: $e');
    }
  }
}
