import 'dart:developer';

import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../features/auth/display/providers/auth_provider.dart';
import '../../../features/auth/display/screens/select_super_markert.dart';
import '../../../features/auth/display/screens/select_super_market_compare.dart';
import '../../../features/auth/display/screens/signin.dart';
import '../../../features/auth/display/screens/signup.dart';
import '../../../features/auth/display/screens/validate.dart';
import '../../../features/get_categories/display/screens/categories.dart';
import '../../../features/get_products/display/screens/products_by_category.dart';
import '../../../features/welcome/screens/splash_screen.dart';
import '../../../features/welcome/screens/welcome_sreen.dart';
import '../../../features/welcome/tabs/tabs.dart';
import 'navigation_services.dart';

class GoRouterApp {
  GoRouterApp();

  GoRouter createRouter() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SplasScreen(),
        ),
        GoRoute(
          path: '/welcome',
          builder: (context, state) => const WelCome(),
        ),
        GoRoute(
          path: '/signin',
          builder: (context, state) => const SignInScreen(),
        ),
        GoRoute(
          path: '/signup',
          builder: (context, state) => const SignUpScreen(),
        ),
        GoRoute(
          path: '/tabs',
          builder: (context, state) => const TabsView(),
        ),
        GoRoute(
          path: '/selectSupermarket',
          builder: (context, state) => SelectSuperMarkertScreen(),
        ),
        GoRoute(
          path: '/selectSupermarketToCompare',
          builder: (context, state) => const SelectCompareMarket(),
        ),

        ///* Product Routes
        GoRoute(
          path: '/verifycount',
          builder: (context, state) => const ValidateAccountScreen(),
        ),
        GoRoute(
          path: NavigateTo.categories,
          name: NavigateTo.categories,
          builder: (context, state) => const CategoriesScreen(),
        ),
        GoRoute(
            path: '/productsByCategory/:name',
            // name: NavigateTo.productsByCategory,
            builder: (context, state) {
              final categorySmartbuy =
                  state.pathParameters['name'] ?? 'no name';
              log('categoria selec $categorySmartbuy');
              return ProductsByCategoryScreen(
                categorySmartbuy: categorySmartbuy,
              );
            }),
        // ...otros enrutamientos...
      ],
      redirect: (context, state) {
        final isGoingTo = state.matchedLocation;
        final authProvider = context.watch<AuthProvider>();

        if (isGoingTo == '/' &&
            authProvider.authStatus == AuthStatus.checking) {
          return null;
        }

        if (authProvider.authStatus == AuthStatus.unauthenticated) {
          if (isGoingTo == '/signin' ||
              isGoingTo == '/signup' ||
              isGoingTo == '/verifycount') return null;

          return '/welcome';
        }

        if (authProvider.currentSupermarket.isEmpty) {
          // log(authProvider.currentSupermarket.toString());
          return '/selectSupermarket';
        }

        return '/tabs';
      },
    );
  }
}
