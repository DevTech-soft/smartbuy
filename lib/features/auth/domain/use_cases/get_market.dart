import 'package:smartbuy/features/auth/domain/repositories/auth_repositories.dart';

import '../entities/market.dart';

class GetMarket {
  final AuthRepository authRepository;

  GetMarket(this.authRepository);
  Future<List<Market>?> call(String token) async {
    return authRepository.getMarket(token);
  }
}
