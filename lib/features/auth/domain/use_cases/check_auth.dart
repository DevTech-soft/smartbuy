import 'package:smartbuy/features/auth/domain/repositories/auth_repositories.dart';

import '../entities/user.dart';

class CheckAuthStatus {
  AuthRepository authRepository;
  CheckAuthStatus(this.authRepository);
  Future<User?> call(String token) async {
    return await authRepository.checkAuthStatus(token);
  }
}
