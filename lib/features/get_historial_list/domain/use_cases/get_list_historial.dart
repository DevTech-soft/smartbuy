import 'package:smartbuy/features/get_historial_list/data/models/list.dart';
import 'package:smartbuy/features/get_historial_list/domain/repositories/historial_list_repository.dart';

class GetHistorial {
  final HistorialListRepository repository;

  GetHistorial(this.repository);
  Future<List<ShoppingListModel>?> call(String userId) {
    return repository.getHistorial(userId);
  }
}
