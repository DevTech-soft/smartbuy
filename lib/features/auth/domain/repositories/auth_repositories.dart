import 'package:dartz/dartz.dart';
import 'package:smartbuy/features/auth/domain/entities/market.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User?>> signin(String email, String password);
  Future<Either<Failure, User?>> signup(
      String email, String fullName, String phone, String password);
  Future<Either<Failure, User?>> verifyEmail(String verificationCode);

  Future<User?> checkAuthStatus(String token);
  Future<List<Market>?> getMarket(String token);
  Future<bool> sendEmailForRecoveycode(String email);
  Future<bool> recoveryPass(String email, String code, String newPass);
}
