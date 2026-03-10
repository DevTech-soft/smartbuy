// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartbuy/features/auth/domain/entities/market.dart';
import 'package:smartbuy/features/auth/domain/use_cases/get_market.dart';
import 'package:smartbuy/features/auth/domain/use_cases/password_recovery.dart';
import 'package:smartbuy/features/auth/domain/use_cases/signin.dart';
import 'package:geolocator/geolocator.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';

import '../../../../core/config/storage_config/key_value_storage_impl.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../data/datasources/remote_data_sources.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/use_cases/check_auth.dart';
import '../../domain/use_cases/signup.dart';
import '../../domain/use_cases/verify_email.dart';
import '../screens/signin.dart';
import '../screens/validate.dart';

enum AuthStatus {
  checking,
  authenticated,
  unauthenticated,
}

class AuthProvider with ChangeNotifier {
  AuthStatus authStatus = AuthStatus.checking;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController recoverCodeController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  int selectedSupermarketIndex = -1;
  List<Market> places = [];
  User? userAuth;
  Market? nearestJumbo;
  Market? nearestLider;
  Market? nearestTottus;
  String selectedSupermarket = '';

  String _currentSupermarket = '';
  String get currentSupermarket => _currentSupermarket;

  void setSupermarket(String nameSuperMarket) {
    _currentSupermarket = nameSuperMarket;
    notifyListeners();
    shared.setString('selectedSupermarket', nameSuperMarket);
  }

  List<Market> availableSupermarkets = [];
  List<Market> finalSuperMarket = [];
  // List<String> availableSupermarketsString = ['Jumbo', 'Lider', 'Tottus'];
  // List<String> availableSupermarketsToCompare = [];
  bool isSendingRecoveryCode = false;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  UiUtils uiUtils = UiUtils();
  late SharedPreferences shared;
  final keyValueStorageService = KeyValueStorageServiceImpl();

//Inicio de sesión
  Future<void> signinUserOrFail(
      BuildContext context, String email, String password) async {
    _isLoading = true;
    notifyListeners();
    AuthRepositoryImpl repositoryImpl =
        AuthRepositoryImpl(RemoteAuthDataSourcesImpl());

    final userSignIn = await Signin(repositoryImpl).call(email, password);
    userSignIn.fold((Failure failure) {
      uiUtils.showFlushBar(
        context: context,
        title: 'Ocurrió un error',
        message: failure.errorMessage ?? '',
        icon: Icons.error,
        duration: 4,
      );
      _isLoading = false;
      notifyListeners();
    }, (User? user) {
      if (user != null) {
        userAuth = user;
        setLoggerUser(userAuth!);
        log('Logged');
        log(user.token);
        _isLoading = false;
        notifyListeners();
      } else {
        uiUtils.showFlushBar(
            context: context, title: 'Error', message: '', icon: Icons.error);
        _isLoading = false;
        notifyListeners();
      }
      _isLoading = false;
      notifyListeners();
      return;
    });
    _isLoading = false;
    notifyListeners();
  }

//Registro del usuario
  Future<bool> signUpUserOrFail(BuildContext context, String email,
      String fullName, String phone, String password) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 5));
    try {
      AuthRepositoryImpl authRepositoryImpl =
          AuthRepositoryImpl(RemoteAuthDataSourcesImpl());
      final signUpOrFail = await SignUp(authRepositoryImpl)
          .call(email, fullName, phone, password);
      signUpOrFail.fold((Failure failure) {
        log(failure.errorMessage ?? '');
        uiUtils.showFlushBar(
            context: context,
            title: 'No se pudo completar',
            message: failure.errorMessage ?? '',
            icon: Icons.error);
        _isLoading = false;
        notifyListeners();
        return false;
      }, (User? user) {
        _isLoading = false;
        notifyListeners();
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => const ValidateAccountScreen()));

        return true;
      });
    } on ServerException catch (e) {
      log("$e");
      uiUtils.showFlushBar(
          context: context,
          title: 'Error',
          message: e.message,
          icon: Icons.error);
      _isLoading = false;
      notifyListeners();
      return false;
    }
    return false;
  }

//envio de correo de validacion
  Future<void> failOrValidateAccount(
      BuildContext context, String verificationCode) async {
    _isLoading = true;
    notifyListeners();
    AuthRepositoryImpl repositoryImpl =
        AuthRepositoryImpl(RemoteAuthDataSourcesImpl());
    final validateAccount =
        await VerifyEmail(repositoryImpl).call(verificationCode);
    validateAccount.fold((Failure failure) {
      uiUtils.showFlushBar(
          context: context,
          title: 'No se pudo completar',
          message: failure.errorMessage ?? '',
          icon: Icons.error);
      _isLoading = false;
      notifyListeners();
    }, (User? user) {
      _isLoading = false;
      notifyListeners();
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const SignInScreen()));
    });
  }

  Future<bool> failOrSendEmailForCode(String email) async {
    AuthRepositoryImpl repositoryImpl =
        AuthRepositoryImpl(RemoteAuthDataSourcesImpl());
    final codeSend = await RecoveyPassword(repositoryImpl).callSenEmail(email);
    if (codeSend) {
      isSendingRecoveryCode = true;
    }
    notifyListeners();
    return codeSend;
  }

  Future<bool> failOrRecoveryPass(
      BuildContext context, String email, String code, String newPass) async {
    AuthRepositoryImpl repositoryImpl =
        AuthRepositoryImpl(RemoteAuthDataSourcesImpl());
    final recovery = await RecoveyPassword(repositoryImpl)
        .callRecoveryPass(email, code, newPass);
    if (recovery == true) {
      isSendingRecoveryCode = false;
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const SignInScreen()));
    } else if (recovery == false) {
      uiUtils.showFlushBar(
          context: context,
          title: 'error',
          message: 'Algo Salio mal revise la informacion',
          icon: Icons.error);
    }
    notifyListeners();
    return recovery;
  }

//variables del token y expiracion
  String? get storedToken => shared.getString('token');
  DateTime? get storedTokenExpiry {
    final storedTime = shared.getInt('tokenTime');
    return storedTime != null
        ? DateTime.fromMillisecondsSinceEpoch(storedTime)
        : null;
  }

//Inicializar el shared
  Future<void> initializeSharedPreferences() async {
    shared =
        await SharedPreferences.getInstance(); // Inicializar SharedPreferences
  }

//Cambia es estado de auth del usuario
  Future<void> setLoggerUser(User user) async {
    await shared.setString('token', user.token);
    await shared.setInt(
        'tokenTime', DateTime.now().millisecondsSinceEpoch + 240 * 1000);
    userAuth = user;
    authStatus = AuthStatus.authenticated;
    notifyListeners();
  }

//revisa el estado de auth para la sesion del usuario
  void checkAuthStatus(BuildContext context) async {
    if (storedToken == null) return logout('', context);
    if (storedTokenExpiry != null &&
        storedTokenExpiry!.isBefore(DateTime.now())) {
      return logout("Token expired", context); // El token ha expirado
    }
    try {
      AuthRepositoryImpl authRepositoryImpl =
          AuthRepositoryImpl(RemoteAuthDataSourcesImpl());
      final userCheckAuth =
          await CheckAuthStatus(authRepositoryImpl).call(storedToken!);
      await setLoggerUser(userCheckAuth!);
      _currentSupermarket = shared.getString('selectedSupermarket') ?? '';
      log(storedToken ?? 'No hay Token');
      notifyListeners();
    } catch (e) {
      logout("Error checking auth status", context);
    }
  }

  Future<void> getMarkets(String token) async {
    try {
      AuthRepositoryImpl authRepositoryImpl =
          AuthRepositoryImpl(RemoteAuthDataSourcesImpl());
      final placesList = await GetMarket(authRepositoryImpl).call(token);
      places = placesList!;
      // log(places[0].name);
    } catch (e) {
      log('getMarkets error AuthProvider $e');
      // uiUtils.showFlushBar(
      //     context: context,
      //     title: 'Error',
      //     message: 'No se han podido cargar supermecados en tu zona',
      //     icon: Icons.error);
    }
  }

  Future<void> findNearestSuperMarket() async {
    Position userLocation = await Geolocator.getCurrentPosition();
    await getMarkets(storedToken!);

    final jumboSuperMarkets = places.where((m) => m.name == 'Jumbo').toList();
    final liderSuperMarkets = places.where((m) => m.name == 'Lider').toList();
    final tottusSuperMarkets = places.where((m) => m.name == 'Tottus').toList();

    final jumboDistances = jumboSuperMarkets.map((e) {
      double latDouble = double.parse(e.latitude);
      double lngDouble = double.parse(e.longitude);
      return Geolocator.distanceBetween(
          userLocation.latitude, userLocation.longitude, latDouble, lngDouble);
    }).toList();

    final liderDistances = liderSuperMarkets.map((e) {
      if (e.latitude != null && e.longitude != null) {
        double latDouble = double.tryParse(e.latitude) ?? 0.0;
        double lngDouble = double.tryParse(e.longitude) ?? 0.0;
        return Geolocator.distanceBetween(userLocation.latitude,
            userLocation.longitude, latDouble, lngDouble);
      }
      return double
          .infinity; // Return a large value to indicate invalid coordinates
    }).toList();

    final tottusDistances = tottusSuperMarkets.map((e) {
      double latDouble = double.parse(e.latitude);
      double lngDouble = double.parse(e.longitude);
      return Geolocator.distanceBetween(
          userLocation.latitude, userLocation.longitude, latDouble, lngDouble);
    }).toList();

    int nearestJumboIndex = jumboDistances.indexOf(jumboDistances
        .reduce((minValue, value) => value < minValue ? value : minValue));
    int nearestLiderIndex = liderDistances.indexOf(liderDistances
        .reduce((minValue, value) => value < minValue ? value : minValue));
    int nearestTottusIndex = tottusDistances.indexOf(tottusDistances
        .reduce((minValue, value) => value < minValue ? value : minValue));

    nearestJumbo = jumboSuperMarkets[nearestJumboIndex];
    nearestLider = liderSuperMarkets[nearestLiderIndex];
    nearestTottus = tottusSuperMarkets[nearestTottusIndex];
    nearestJumbo?.imgs = 'assets/images/Logo_Jumbo.png';
    nearestLider?.imgs = 'assets/images/logo_lider.png';
    nearestTottus?.imgs = 'assets/images/tottus-logo.png';
    availableSupermarkets = [nearestJumbo!, nearestLider!, nearestTottus!];

    notifyListeners();
  }

  Future<void> logout(String? errorMessage, BuildContext context) async {
    ProductsProvider productsProvider = context.read<ProductsProvider>();
    await shared.remove('token');
    await shared.remove('tokenTime');
    emailController.clear();
    passwordController.clear();
    _currentSupermarket = '';
    void resetData() {
      productsProvider.selectedProducts.clear(); // Limpiar la lista de compras
      notifyListeners();
    }

    authStatus = AuthStatus.unauthenticated;
    notifyListeners();
  }
}
