import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repositories.dart';

class VerifyEmail {
  AuthRepository authRepository;
  VerifyEmail(this.authRepository);
  Future<Either<Failure, User?>> call(String verificationCode) async {
    return await authRepository.verifyEmail(verificationCode);
  }
}
