import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class NavigateTo {
  static const String main = '/';
  static const String index = '/index';
  static const String singIn = '/singIn';
  static const String singUp = '/singUp';
  static const String products = '/products';
  static const String categories = '/categories';
  static const String productsByCategory = '/productsByCategory';
  static const String selectMarkert = '/selectSupermarket';
}

class NavigateBy {
  static void push(BuildContext context, String path) async {
    await GoRouter.of(context).push(path);
  }

  static void pop(BuildContext context) {
    GoRouter.of(context).pop();
  }

  static Future<bool> maybePop(BuildContext context) async {
    return await Navigator.maybePop(context);
  }
}
