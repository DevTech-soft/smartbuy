// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/features/get_historial_list/display/providers/list_provider.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';

import '../../../features/auth/display/providers/auth_provider.dart';
import '../filled_button.dart';
import '../text.dart';

class SideMenuUser extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const SideMenuUser({super.key, required this.scaffoldKey});

  @override
  State<SideMenuUser> createState() => _SideMenuUserState();
}

class _SideMenuUserState extends State<SideMenuUser> {
  int navDrawerIndex = 0;
  late AuthProvider authProvider;
  late ProductsProvider productsProvider;
  late ListProvider listProvider;
  bool isLoaded = false;
  @override
  void didChangeDependencies() {
    if (!isLoaded) {
      isLoaded = true;
      authProvider = Provider.of<AuthProvider>(context);
      productsProvider = Provider.of<ProductsProvider>(context);
      listProvider = Provider.of<ListProvider>(context);
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final hasNotch = MediaQuery.of(context).viewPadding.top > 35;
    final textStyles = Theme.of(context).textTheme;
    final bool isSocio =
        authProvider.userAuth?.roles.contains('socio') ?? false;

    return NavigationDrawer(
        surfaceTintColor: Color(0xFFe74243),
        indicatorColor: Color(0xFFe74243),
        elevation: 1,
        selectedIndex: navDrawerIndex,
        onDestinationSelected: (value) {
          setState(() {
            navDrawerIndex = value;
          });

          // final menuItem = appMenuItems[value];
          // context.go('/products');
          // NavigateBy.push(
          //   context,
          //   NavigateTo.products,
          // );
          widget.scaffoldKey.currentState?.closeDrawer();
        },
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(20, hasNotch ? 0 : 20, 16, 0),
            child: const TextView(
              texto: 'Smartbuy',
              fontSize: 22,
              fontWeight: FontWeight.w300,
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 16, 20),
            child: TextView(
              texto: 'Elige con confianza',
              fontSize: 18,
              fontWeight: FontWeight.w300,
            ),
          ),
          // const NavigationDrawerDestination(
          //   icon: Icon(Icons.home_outlined),
          //   label: Text('Productos'),
          // ),
          const Padding(
            padding: EdgeInsets.fromLTRB(28, 16, 28, 10),
            child: Divider(
              color: Colors.black,
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(28, 10, 16, 10),
            child: Text('Otras opciones'),
          ),
          if (!isSocio)
            const NavigationDrawerDestination(
              backgroundColor: Colors.grey,
              icon: Icon(Icons.admin_panel_settings_rounded),
              label: TextView(
                texto: 'Conocenos',
                fontSize: 16,
                fontWeight: FontWeight.w300,
              ),
            ),
          const NavigationDrawerDestination(
            backgroundColor: Color(0xFFe74243),
            icon: Icon(Icons.settings_suggest_sharp),
            label: TextView(
              texto: 'Configuración',
              fontSize: 16,
              fontWeight: FontWeight.w300,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomFilledButton(
                buttonColor: Color(0xFFe74243),
                onPressed: () async {
                  authProvider.logout('', context);
                  // productsProvider.resetData();
                  // await listProvider.clearSavedLists();
                },
                text: 'Cerrar sesión'),
          ),
        ]);
  }
}
