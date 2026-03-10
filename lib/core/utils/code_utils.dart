class CodeUtils {
  static bool checkValidEmail(String email) {
    return RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email);
  }

  static bool validatePassword(String password) {
    // Verificar si la contraseña tiene al menos 8 caracteres
    if (password.length < 8) {
      return false;
    }

    // Verificar si la contraseña contiene al menos una letra mayúscula
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return false;
    }

    // Verificar si la contraseña contiene al menos una letra minúscula
    if (!password.contains(RegExp(r'[a-z]'))) {
      return false;
    }

    // Verificar si la contraseña contiene al menos un número
    if (!password.contains(RegExp(r'[0-9]'))) {
      return false;
    }
    return true;
  }
}
