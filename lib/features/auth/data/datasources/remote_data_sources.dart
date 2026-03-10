import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:smartbuy/core/config/constants/enviroment.dart';
import 'package:smartbuy/features/auth/data/models/market.dart';
import 'package:smartbuy/features/auth/domain/entities/market.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../models/user.dart';

abstract class RemoteAuthDataSources {
  Future<User> signin(String email, String password);
  Future<User> signup(
      String email, String fullName, String phone, String password);
  Future<User> verifyEmail(String verificationCode);

  Future<User> checkAuthStatus(String token);
  Future<List<Market>?> getMarket(String token);
  Future<bool> sendEmailForRecoveycode(String email);
  Future<bool> recoveryPass(String email, String code, String newPass);
}

class RemoteAuthDataSourcesImpl implements RemoteAuthDataSources {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiUrl));
  @override
  Future<User> checkAuthStatus(String token) async {
    try {
      final reponse = await dio.get('api/auth/check_status',
          options: Options(headers: {'Authorization': 'Bearer $token'}));
      final user = UserModel.userSignInJsonToEntity(reponse.data);
      return user;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw ServerException(e.response?.data['detail'] ?? 'Not authenticate');
      }
      if (e.type == DioExceptionType.connectionTimeout) {
        throw const ServerException('Revisa la conexion a internet');
      }
      log('AuthRemoteDataSources CheckAth Exception $e');
      throw ServerFailure(errorMessage: '$e');
    }
  }

  @override
  Future<User> signin(String email, String password) async {
    try {
      final response = await dio.post(
          'https://b6gsvvurky.us-east-1.awsapprunner.com/api/auth/signin',
          data: {'email': email, 'password': password});

      final user = UserModel.userSignInJsonToEntity(response.data);
      return user;
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw ServerException(
            e.response?.data['detail'] ?? 'Credenciales incorrectas');
      }
      if (e.type == DioExceptionType.connectionTimeout) {
        throw const ServerException('Revisa la conexion a internet');
      }
      throw ServerFailure(
        errorMessage: e.response?.data['detail'] ?? 'Cuenta no verificada',
      );
    } catch (e) {
      throw ServerException("$e");
    }
  }

  @override
  Future<User> signup(
      String email, String fullName, String phone, String password) async {
    try {
      DateTime now = DateTime.now();
      final response = await dio.post(
        'api/auth/signup',
        data: {
          'email': email,
          'fullName': fullName,
          'phone': phone,
          'password': password,
          'disabled': true,
          'code': '',
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
        },
        options: Options(
          headers: {
            'Content-Type':
                'application/json', // Agrega el encabezado Content-Type
          },
        ),
      );
      if (response.statusCode == 201) {
        final user = UserModel.userSignUpJsonToEntity(response.data);
        log('usertokten ${user.token}');
        return user;
      } else {
        // Manejar la respuesta del servidor en caso de un estado no válido
        throw const ServerException('No se pudo crear el usuario.');
      }
    } on DioException catch (e) {
      final translationMap = {
        'User already exists': 'El usuario ya está registrado.',
        'Another user has that phone number':
            'El numero de telefo ya esta en uso'
      };
      if (e.response?.statusCode == 404) {
        // Manejar el caso cuando el usuario ya existe
        throw const ServerException('No se ha podido completar.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        throw const ServerException('Revisa la conexión a internet');
      } else {
        throw ServerException(
            (translationMap[e.response?.data['detail']]) ?? '');
      }
    } catch (e) {
      throw const ServerException('Algo Salió mal');
    }
  }

  @override
  Future<User> verifyEmail(String verificationCode) async {
    try {
      final user = await dio.post(
        'api/auth/verify_email',
        data: {'verificationCode': verificationCode},
      );
      return UserModel.userVerificateJsonToEntity(user.data);
    } on DioException catch (e) {
      final translationMap = {
        'User already exists': 'El usuario ya está registrado.',
        'Another user has that phone number':
            'El numero de telefo ya esta en uso'
      };
      if (e.response?.statusCode == 404) {
        throw ServerException(
            e.response?.data['detail'] ?? 'Codigo incorrecto');
      }

      if (e.type == DioExceptionType.connectionTimeout) {
        throw const ServerException('Revisa la conexion a internet');
      }

      throw ServerException(
          e.response?.data['detail'] ?? 'Cuenta no verificada');
    }
  }

  @override
  Future<List<MarketModel>?> getMarket(String token) async {
    try {
      final List<MarketModel> markets = [];
      final reponse = await dio.get<List>('api/get/places',
          options: Options(headers: {'Authorization': 'Bearer $token'}));
      if (reponse.statusCode == 200) {
        for (var market in reponse.data ?? []) {
          markets.add(MarketModel.fromMap(market));
        }
      }
      return markets;
    } on ServerException catch (e) {
      log('Error remotedataSource getMarkets error: $e');
    }
    return null;
  }

  @override
  Future<bool> recoveryPass(String email, String code, String newPass) async {
    try {
      final response = await dio.post('/api/auth/reset_password',
          data: {'email': email, 'code': code, 'new_password': newPass});
      if (response.statusCode == 200) {
        log('se ha reestablecido con exito la contraseña');
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      log(e.response?.data['details']);
    }
    throw UnimplementedError();
  }

  @override
  Future<bool> sendEmailForRecoveycode(String email) async {
    try {
      final response = await dio
          .post('/api/auth/request_password_reset', data: {'email': email});
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode != 201) {
        throw ServerException(e.response?.data['detail']);
      }
    }
    throw UnimplementedError();
  }
}
