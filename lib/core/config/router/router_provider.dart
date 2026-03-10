import 'package:flutter/material.dart';

import '../../../features/auth/display/providers/auth_provider.dart';
// import 'package:provider/provider.dart';

class RouterProvider with ChangeNotifier {
  AuthStatus _authStatus = AuthStatus.checking;

  AuthStatus get authStatus => _authStatus;

  set authStatus(AuthStatus value) {
    if (_authStatus != value) {
      _authStatus = value;
      notifyListeners();
    }
  }
}

// final authProvider = ChangeNotifierProvider<AuthNotifier>(create: (ref) {
//   return AuthNotifier();
// });

// class RouterProvider with ChangeNotifier {
//   final AuthNotifier _authNotifier;

//   RouterProvider(this._authNotifier) {
//     _authNotifier.addListener(() {
//       notifyListeners();
//     });
//   }

//   AuthStatus get authStatus => _authNotifier.authStatus;
// }

