import 'package:dartz/dartz.dart';
import 'package:smartbuy/features/auth/domain/repositories/auth_repositories.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

class SignUp {
  AuthRepository authRepository;

  SignUp(this.authRepository);

  Future<Either<Failure, User?>> call(
      String email, String fullName, String phone, String password) async {
    return await authRepository.signup(email, fullName, phone, password);
  }
}
