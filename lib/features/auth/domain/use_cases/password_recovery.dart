import 'package:smartbuy/features/auth/domain/repositories/auth_repositories.dart';

class RecoveyPassword {
  final AuthRepository authRepository;

  RecoveyPassword(this.authRepository);
  Future<bool> callSenEmail(String email) async {
    return authRepository.sendEmailForRecoveycode(email);
  }

  Future<bool> callRecoveryPass(
      String email, String code, String newPass) async {
    return authRepository.recoveryPass(email, code, newPass);
  }
}
