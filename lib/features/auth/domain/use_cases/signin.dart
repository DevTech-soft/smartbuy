import 'package:dartz/dartz.dart';
import 'package:smartbuy/core/errors/failures.dart';
import 'package:smartbuy/features/auth/domain/entities/user.dart';
import 'package:smartbuy/features/auth/domain/repositories/auth_repositories.dart';

class Signin {
  AuthRepository authRepository;

  Signin(this.authRepository);

  Future<Either<Failure, User?>> call(String email, String password) async {
    return await authRepository.signin(email, password);
  }
}
