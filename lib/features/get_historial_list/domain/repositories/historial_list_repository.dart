import 'package:smartbuy/features/get_historial_list/data/models/list.dart';

abstract class HistorialListRepository {
  Future<void> saveList(ShoppingListModel lists, String userId);
  Future<List<ShoppingListModel>?> getHistorial(String userId);
}
