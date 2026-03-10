import 'package:smartbuy/features/get_historial_list/data/models/list.dart';
import 'package:smartbuy/features/get_historial_list/domain/repositories/historial_list_repository.dart';

class CreateList {
  final HistorialListRepository repository;

  CreateList(this.repository);
  Future<void> call(ShoppingListModel lists, String userId) {
    return repository.saveList(lists, userId);
  }
}
