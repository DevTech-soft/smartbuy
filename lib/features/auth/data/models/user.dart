import '../../domain/entities/user.dart';

class UserModel {
  // UserModel({
  //   super.id,
  //   required super.email,
  //   required super.fullName,
  //   required super.phone,
  //   required super.password,
  //   required super.disabled,
  //   required super.roles,
  //   required super.token,
  //   required super.code,
  //   required super.createdAt,
  //   required super.updatedAt,
  // });

  // factory UserModel.fromMap(Map<String, dynamic> map) {
  //   final String createdAt = map['created_at'] ?? '';
  //   final String updatedAt = map['updated_at'] ?? '';
  //   DateTime createdDateTime = DateTime.tryParse(createdAt) ?? DateTime.now();
  //   DateTime updatedDateTime = DateTime.tryParse(updatedAt) ?? DateTime.now();
  //   return UserModel(
  //     id: map['user']['id'] ?? '',
  //     email: map['user']['email'] ?? '',
  //     fullName: map['user']['fullName'] ?? '',
  //     phone: map['user']['password'] ?? '',
  //     password: map['user']['password'] ?? '',
  //     disabled: map['user']['disabled'] ?? true,
  //     roles: List<String>.from(map['user']['roles'] ?? []),
  //     token: map['token'] ?? '',
  //     code: map['code'] ?? '',
  //     createdAt: createdDateTime,
  //     updatedAt: updatedDateTime,
  //   );
  // }

  // Map<String, dynamic> toMap(data) {
  //   return {
  //     'user': {
  //       'id': id,
  //       'email': email,
  //       'fullName': fullName,
  //       'password': password,
  //       'disabled': disabled,
  //       'roles': roles,
  //     },
  //     'token': token,
  //     'code': code,
  //     'created_at': createdAt.toIso8601String(),
  //     'updated_at': updatedAt.toIso8601String(),
  //   };
  // }

  static User userSignInJsonToEntity(Map<String, dynamic> json) {
    // Obtener valores del objeto JSON y proporcionar valores predeterminados si son nulos
    String id = json['user']['id'] ?? '';
    String email = json['user']['email'] ?? '';
    String fullName = json['user']['fullName'] ?? '';
    String phone = json['user']['phone'] ?? '';
    String password = json['user']['password'] ?? '';
    bool disabled = json['user']['disabled'] ?? true;
    List<String> roles = List<String>.from(json['user']['roles'] ?? []);
    String token = json['token'] ?? '';
    String code = json['code'] ?? '';
    // ignore: non_constant_identifier_names
    String created_at = json['created_at'] ?? '';
    // ignore: non_constant_identifier_names
    String updated_at = json['updated_at'] ?? '';

    // Crear objetos DateTime a partir de las cadenas de fecha
    DateTime createdDateTime = DateTime.tryParse(created_at) ?? DateTime.now();
    DateTime updatedDateTime = DateTime.tryParse(updated_at) ?? DateTime.now();

    // Crear la instancia de User con los valores obtenidos o predeterminados
    return User(
      id: id,
      email: email,
      fullName: fullName,
      phone: phone,
      password: password,
      disabled: disabled,
      roles: roles,
      token: token,
      code: code,
      createdAt: createdDateTime,
      updatedAt: updatedDateTime,
    );
  }

  static User userSignUpJsonToEntity(Map<String, dynamic> json) {
    // Obtener valores del objeto JSON y proporcionar valores predeterminados si son nulos
    String id = json['id'] ?? '';
    String email = json['email'] ?? '';
    String fullName = json['fullName'] ?? '';
    String phone = json['phone'] ?? '';
    String password = json['password'] ?? '';
    bool disabled = json['disabled'] ?? true;
    List<String> roles = List<String>.from(json['roles'] ?? []);
    String token = json['token'] ?? '';
    String code = json['code'] ?? '';
    // ignore: non_constant_identifier_names
    String created_at = json['created_at'] ?? '';
    // ignore: non_constant_identifier_names
    String updated_at = json['updated_at'] ?? '';

    // Crear objetos DateTime a partir de las cadenas de fecha
    DateTime createdDateTime = DateTime.tryParse(created_at) ?? DateTime.now();
    DateTime updatedDateTime = DateTime.tryParse(updated_at) ?? DateTime.now();

    // Crear la instancia de User con los valores obtenidos o predeterminados
    return User(
      id: id,
      email: email,
      fullName: fullName,
      phone: phone,
      password: password,
      disabled: disabled,
      roles: roles,
      token: token,
      code: code,
      createdAt: createdDateTime,
      updatedAt: updatedDateTime,
    );
  }

  static User userVerificateJsonToEntity(Map<String, dynamic> json) {
    // Obtener valores del objeto JSON y proporcionar valores predeterminados si son nulos
    String id = json['id'] ?? '';
    String email = json['email'] ?? '';
    String fullName = json['fullName'] ?? '';
    String phone = json['phone'] ?? '';
    String password = json['password'] ?? '';
    bool disabled = json['disabled'] ?? false;
    List<String> roles = List<String>.from(json['roles'] ?? []);
    String token = json['token'] ?? '';
    String code = json['code']?.toString() ??
        ''; // Asegúrate de obtener el código como String
    // ignore: non_constant_identifier_names
    String created_at = json['created_at'] ?? '';
    // ignore: non_constant_identifier_names
    String updated_at = json['updated_at'] ?? '';

    // Crear objetos DateTime a partir de las cadenas de fecha
    DateTime createdDateTime = DateTime.tryParse(created_at) ?? DateTime.now();
    DateTime updatedDateTime = DateTime.tryParse(updated_at) ?? DateTime.now();

    // Crear la instancia de User con los valores obtenidos o predeterminados
    return User(
      id: id,
      email: email,
      fullName: fullName,
      phone: phone,
      password: password,
      disabled: disabled,
      roles: roles,
      token: token,
      code: code,
      createdAt: createdDateTime,
      updatedAt: updatedDateTime,
    );
  }
}
