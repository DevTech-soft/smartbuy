import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartbuy/features/get_historial_list/data/data_sources/remote_data_sources.dart';
import 'package:smartbuy/features/get_historial_list/data/models/list.dart';
import 'package:smartbuy/features/get_historial_list/data/repositories/historial_repository_impl.dart';

import 'package:smartbuy/features/get_historial_list/domain/use_cases/get_list_historial.dart';
import 'package:smartbuy/features/get_historial_list/domain/use_cases/save_list.dart';

import '../../../auth/display/providers/auth_provider.dart';

class ListProvider with ChangeNotifier {
  List<ShoppingListModel>? lists = [];
  String totalProducts = '';
  String nameMarket = '';
  String locationMarket = '';

  Future<void> saveList(BuildContext context, ShoppingListModel lists) async {
    try {
      AuthProvider authProvider = context.read<AuthProvider>();
      HistorialRepositoryImpl historialRepositoryImpl = HistorialRepositoryImpl(
          remoteDataSource:
              HistorialRemoteDataSourcesImpl(authProvider.storedToken!));
      final list = await CreateList(historialRepositoryImpl)
          .call(lists, authProvider.userAuth!.id!);
      return list;
    } catch (e) {
      log('Se genero un error al crear la lista, prov: $e');
    }
    notifyListeners();
  }

  Future<void> getHistorial(BuildContext context) async {
    try {
      AuthProvider authProvider = context.read<AuthProvider>();
      HistorialRepositoryImpl historialRepositoryImpl = HistorialRepositoryImpl(
          remoteDataSource:
              HistorialRemoteDataSourcesImpl(authProvider.storedToken!));
      final list = await GetHistorial(historialRepositoryImpl)
          .call(authProvider.userAuth!.id!);
      if (list != null) {
        lists = list;
      } else {
        log('No hay Listas');
      }
    } catch (e) {
      log('error prov getHistorial: $e');
    }
  }

  // Future<void> saveProductList(List<ShoppingList> lists) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final existingListsJson = prefs.getStringList('shoppingLists');
  //   final existingLists = existingListsJson != null
  //       ? existingListsJson.map((json) => jsonDecode(json)).toList()
  //       : [];

  //   final List<Map<String, dynamic>> serializedLists = lists
  //       .map((list) => {
  //             'user_id': list.userid,
  //             'marketName': list.marketName,
  //             'marketAddress': list.marketAddress,
  //             'products': list.products,
  //             'price': list.price,
  //           })
  //       .toList();
  //   existingLists.addAll(serializedLists);

  //   final combinedListsJson = existingLists.map((e) => jsonEncode(e)).toList();
  //   await prefs.setStringList('shoppingLists', combinedListsJson);
  // }

  // Future<List<ShoppingList>> loadProductLists() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final serializedLists = prefs.getStringList('shoppingLists');

  //   if (serializedLists == null || serializedLists.isEmpty) {
  //     return [];
  //   }

  //   lists = serializedLists
  //       .map((listJson) => ShoppingList.fromJson(jsonDecode(listJson)))
  //       .toList();
  //   return lists;
  // }

  Future<void> clearSavedLists() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('shoppingLists');
  }
}
