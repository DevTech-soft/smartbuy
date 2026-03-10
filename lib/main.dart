import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/get_categories/display/providers/categorie_provider.dart';
import 'package:smartbuy/features/get_historial_list/display/providers/list_provider.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';

import 'core/config/constants/enviroment.dart';
import 'core/config/router/router_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Environment.initEnvironmet();

  final permissionStatus = await Permission.location.request();
  if (permissionStatus.isGranted) {
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final goRouterApp = GoRouterApp();
    final router = goRouterApp.createRouter();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => CategorieProvider()),
        ChangeNotifierProvider(create: (context) => ProductsProvider()),
        ChangeNotifierProvider(create: (context) => ListProvider()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        title: 'SmartBuy',
        // home: SplasScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
