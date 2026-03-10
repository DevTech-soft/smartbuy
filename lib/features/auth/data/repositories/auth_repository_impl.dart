import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:smartbuy/features/auth/domain/entities/market.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repositories.dart';
import '../datasources/remote_data_sources.dart';

class AuthRepositoryImpl implements AuthRepository {
  RemoteAuthDataSources remoteAuthDataSources;

  AuthRepositoryImpl(this.remoteAuthDataSources);
  @override
  Future<User?> checkAuthStatus(String token) async {
    try {
      return (await remoteAuthDataSources.checkAuthStatus(token));
    } on ServerFailure catch (e) {
      log('error AuthRepositoryImpl $e');
      return null;
    }
  }

  @override
  Future<Either<Failure, User?>> signin(String email, String password) async {
    try {
      return Right(await remoteAuthDataSources.signin(email, password));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.message));
    }
  }

  @override
  Future<Either<Failure, User?>> signup(
      String email, String fullName, String phone, String password) async {
    try {
      return Right(
          await remoteAuthDataSources.signup(email, fullName, phone, password));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.message));
    }
  }

  @override
  Future<Either<Failure, User?>> verifyEmail(String verificationCode) async {
    try {
      return Right(await remoteAuthDataSources.verifyEmail(verificationCode));
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.message));
    }
  }

  @override
  Future<List<Market>?> getMarket(String token) async {
    try {
      return (await remoteAuthDataSources.getMarket(token));
    } on ServerException catch (e) {
      log('auth RepositoryImpl error getMarket error: $e');
      return null;
    }
  }

  @override
  Future<bool> recoveryPass(String email, String code, String newPass) async {
    try {
      return (await remoteAuthDataSources.recoveryPass(email, code, newPass));
    } on ServerException catch (e) {
      log('auht repositoryImpl error recoveryPass error: $e');
      return false;
    }
  }

  @override
  Future<bool> sendEmailForRecoveycode(String email) async {
    try {
      return (await remoteAuthDataSources.sendEmailForRecoveycode(email));
    } on ServerException catch (e) {
      log('auht repositoryImpl error sendEmailForRecovery error: $e');
      return false;
    }
  }
}
