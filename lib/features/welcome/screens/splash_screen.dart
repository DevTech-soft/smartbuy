import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';
import 'package:loading_indicator/loading_indicator.dart';
import '../../../core/utils/ui_utils.dart';

class SplasScreen extends StatefulWidget {
  const SplasScreen({super.key});

  @override
  State<SplasScreen> createState() => _SplasScreenState();
}

class _SplasScreenState extends State<SplasScreen> {
  bool isScreenLoaded = false;
  UiUtils uiUtils = UiUtils();
  late AuthProvider authProvider;
  late ProductsProvider productsProvider;

  @override
  void didChangeDependencies() async {
    if (!isScreenLoaded) {
      isScreenLoaded = true;
      authProvider = Provider.of<AuthProvider>(context);
      productsProvider = Provider.of<ProductsProvider>(context);
      await authProvider.initializeSharedPreferences();
      authProvider.checkAuthStatus(context);
      uiUtils.getDeviceSize(context: context);

      productsProvider.loadSelectedProductsFromSharedPreferences();
      if (authProvider.authStatus == AuthStatus.authenticated) {
        await authProvider.findNearestSuperMarket();
        await productsProvider.getProductByPage(context);
      }
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        backgroundColor: Color.fromARGB(255, 255, 255, 255),
        body: Center(
          child: LoadingIndicator(
              indicatorType: Indicator.ballClipRotatePulse,

              /// Required, The loading type of the widget
              colors: [Color.fromARGB(255, 255, 0, 0)],

              /// Optional, The color collections
              strokeWidth: 2,

              /// Optional, The stroke of the line, only applicable to widget which contains line
              backgroundColor: Color.fromARGB(255, 255, 255, 255),

              /// Optional, Background of the widget
              pathBackgroundColor: Color.fromARGB(164, 255, 0, 0)

              /// Optional, the stroke backgroundColor
              ),
        ));
  }
}
