// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/back_buttom.dart';
import 'package:smartbuy/core/utils/compare_lists.dart/optimized_list.dart';
import 'package:smartbuy/core/utils/compare_lists.dart/orders_list.dart';
import 'package:smartbuy/core/utils/compare_lists.dart/orders_list_by_match.dart';
import 'package:smartbuy/features/get_products/display/widgets/search_bar.dart';

import '../../../core/config/router/navigation_services.dart';
import '../../../core/utils/text.dart';
import '../../../core/utils/ui_utils.dart';
import '../../auth/display/providers/auth_provider.dart';
import '../../get_products/display/providers/products_provider.dart';
import '../../get_products/domain/entities/product.dart';

class MyListTab extends StatelessWidget {
  const MyListTab({super.key});

  @override
  Widget build(BuildContext context) {
    ProductsProvider productsProvider = Provider.of<ProductsProvider>(context);
    AuthProvider authProvider = Provider.of<AuthProvider>(context);
    final products = productsProvider.selectedProducts;
    final textStyles = Theme.of(context).textTheme;
    UiUtils uiUtils = UiUtils();
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          flexibleSpace: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Center(
                    child: TextView(
                      texto: 'Mi lista',
                      fontSize: 17,
                    ),
                  ),
                  GestureDetector(
                    child: const Row(
                      children: [
                        Icon(Icons.shopify_outlined),
                        TextView(
                          texto: 'Canasta Optima',
                          fontSize: 12,
                        )
                      ],
                    ),
                    onTap: () async {
                      showDialog(
                        context: context,
                        barrierDismissible:
                            false, // Impide cerrar el diálogo tocando afuera
                        builder: (BuildContext context) {
                          return const AlertDialog(
                            backgroundColor: Colors.transparent,
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                LoadingIndicator(
                                    indicatorType:
                                        Indicator.ballClipRotatePulse,
                                    colors: [Color.fromARGB(255, 4, 245, 24)],
                                    strokeWidth: 2,
                                    backgroundColor: Colors.transparent,
                                    pathBackgroundColor:
                                        Color.fromARGB(255, 4, 245, 24)),
                                SizedBox(height: 16),
                                Text(
                                  'Optimizando Productos...',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                      await Future.delayed(Duration(milliseconds: 2000));
                      Navigator.of(context).pop();
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => OptimezedListScreen(
                                authProvider: authProvider,
                              )));
                    },
                  )
                ],
              ),
            ),
          ),
        ),
        body: (products.isEmpty)
            ? buildEmptyOrders()
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: uiUtils.screenHeight * 0.65,
                      child: ListView(
                        children: [
                          _orders(context, productsProvider, authProvider),
                        ],
                      ),
                    ),
                    // _moreContent(context),
                    // const SizedBox(height: 20.0),
                    // _checkoutResume(
                    //   Column(
                    //     children: [
                    //       _itemsCheckOutResume(
                    //           title:
                    //               '${authProvider.currentSupermarket} (${productsProvider.getLenghtForProdustInCeckList(authProvider.currentSupermarket)} Productos)',
                    //           value:
                    //               '\$ ${productsProvider.getTotalSelectedProductsPrice(authProvider.currentSupermarket)}',
                    //           context: context,
                    //           productsProvider: productsProvider),
                    //       ...authProvider.availableSupermarketsString
                    //           .where(
                    //         (superMarket) =>
                    //             superMarket != authProvider.currentSupermarket,
                    //       )
                    //           .map(
                    //         (superMarket) {
                    //           final value =
                    //               '\$ ${productsProvider.getTotalSelectedProductsPriceForOtherSupermarket(superMarket)}';
                    //           return _itemsCheckOutResume(
                    //               title:
                    //                   '$superMarket (${productsProvider.getLenghtForProdustInCeckList(superMarket)} Productos)',
                    //               value: value,
                    //               context: context,
                    //               productsProvider: productsProvider);
                    //         },
                    //       ),
                    //     ],
                    //   ),
                    // ),

                    SizedBox(height: 5),
                    TextView(
                      texto: '¿Como deseas comparar tu lista?',
                      fontSize: 13,
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: _buttonCheckout(
                            context,
                            'Comparar Lista',
                            () async {
                              showDialog(
                                context: context,
                                barrierDismissible:
                                    false, // Impide cerrar el diálogo tocando afuera
                                builder: (BuildContext context) {
                                  return const AlertDialog(
                                    backgroundColor: Colors.transparent,
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        LoadingIndicator(
                                            indicatorType:
                                                Indicator.ballClipRotatePulse,
                                            colors: [
                                              Color.fromARGB(255, 4, 245, 24)
                                            ],
                                            strokeWidth: 2,
                                            backgroundColor: Colors.transparent,
                                            pathBackgroundColor: Color.fromARGB(
                                                255, 4, 245, 24)),
                                        SizedBox(height: 16),
                                        Text('Cargando Listas...',
                                            style:
                                                TextStyle(color: Colors.white)),
                                      ],
                                    ),
                                  );
                                },
                              );
                              await Future.delayed(
                                  Duration(milliseconds: 2000));
                              Navigator.of(context).pop();

                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (_) => OrderPage(
                                      productsProvider: productsProvider)));
                            },
                          ),
                        ),
                        Expanded(
                          child: _buttonCheckout(
                            context,
                            'Coincidencias',
                            () async {
                              showDialog(
                                context: context,
                                barrierDismissible:
                                    false, // Impide cerrar el diálogo tocando afuera
                                builder: (BuildContext context) {
                                  return const AlertDialog(
                                    backgroundColor: Colors.transparent,
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        LoadingIndicator(
                                            indicatorType:
                                                Indicator.ballClipRotatePulse,
                                            colors: [
                                              Color.fromARGB(255, 4, 245, 24)
                                            ],
                                            strokeWidth: 2,
                                            backgroundColor: Colors.transparent,
                                            pathBackgroundColor: Color.fromARGB(
                                                255, 4, 245, 24)),
                                        SizedBox(height: 16),
                                        Text('Cargando Coincidencias...',
                                            style:
                                                TextStyle(color: Colors.white)),
                                      ],
                                    ),
                                  );
                                },
                              );
                              await Future.delayed(
                                  Duration(milliseconds: 2000));
                              Navigator.of(context).pop();
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (_) => OrderPageByMatch(
                                      productsProvider: productsProvider)));
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ));
  }

  Widget _orders(BuildContext context, ProductsProvider productsProvider,
      AuthProvider authProvider) {
    return Column(
      children: [_cardOrder(context, productsProvider, authProvider)],
    );
  }

  Widget _cardOrder(BuildContext context, ProductsProvider productsProvider,
      AuthProvider authProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromRGBO(248, 248, 248, 1.0),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(210, 211, 215, 1.0),
            spreadRadius: 1.0,
            blurRadius: 4.0,
          )
        ],
      ),
      child: Column(
        children: [
          for (var selectedProduct in productsProvider.selectedProducts)
            _items(context, selectedProduct, productsProvider, authProvider),
        ],
      ),
    );
  }

  Widget _items(BuildContext context, Product selectedProduct,
      ProductsProvider productsProvider, AuthProvider authProvider) {
    return Container(
      decoration: BoxDecoration(
        border:
            Border(bottom: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment
            .spaceBetween, // Ajustar esta alineación según tu preferencia
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            // Utiliza Expanded para que el texto ocupe el espacio restante
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextView(
                  texto:
                      '${selectedProduct.name} x (${selectedProduct.quantity.toString()})',
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  fontSize: 15.0,
                ),
                TextView(
                  texto: selectedProduct.marca,
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  fontSize: 12.0,
                ),
                TextView(
                  texto: selectedProduct.categoryNivel1,
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  fontSize: 12.0,
                )
              ],
            ),
          ),
          const SizedBox(
              width: 20), // Ajusta este valor para separar el precio del icono
          TextView(
            texto: (authProvider.currentSupermarket == 'Jumbo')
                ? '\$ ${selectedProduct.precioJumbo * selectedProduct.quantity}'
                : (authProvider.currentSupermarket == 'Lider')
                    ? '\$ ${selectedProduct.precioLider * selectedProduct.quantity}'
                    : '\$ ${selectedProduct.precioTottus * selectedProduct.quantity}',
            color: Colors.black,
            fontWeight: FontWeight.w300,
            fontSize: 15.0,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              productsProvider.removeProductsFromMyList(selectedProduct);
            },
          ),
        ],
      ),
    );
  }

  Widget buildEmptyOrders() {
    return Container(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Image(
                width: 190,
                height: 190,
                image: AssetImage('assets/images/no_image.png')),
            Container(
                margin: const EdgeInsets.only(top: 20.0),
                child: const TextView(
                    texto: 'Cart Empty',
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.bold)),
            Container(
              margin: const EdgeInsets.only(top: 20.0),
              padding: const EdgeInsets.symmetric(horizontal: 50.0),
              child: const TextView(
                  texto: 'Crea tu carro y recibe tu pedidos en minutos',
                  textAlign: TextAlign.center,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 17),
            ),
            Container(
              margin: const EdgeInsets.only(top: 20.0),
              padding: const EdgeInsets.symmetric(horizontal: 50.0),
              child: const TextView(
                  texto: 'Encuentra los mejores Precios',
                  textAlign: TextAlign.center,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 14),
            )
          ],
        ),
      ),
    );
  }

  Widget _moreContent(context) {
    return GestureDetector(
      onTap: () {
        NavigateBy.pop(context);
      },
      child: const ListTile(
        title: TextView(
          texto: 'Add more items',
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 17.0,
        ),
      ),
    );
  }

  Widget _checkoutResume(
    Widget child,
  ) {
    return Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.symmetric(vertical: 10),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(210, 211, 215, 1.0),
              spreadRadius: 1.0,
              blurRadius: 4.0,
            )
          ],
        ),
        child: child);
  }

  Widget _itemsCheckOutResume(
      {required title,
      required value,
      required context,
      required ProductsProvider productsProvider}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: TextView(
              texto: title,
              fontWeight: FontWeight.w500,
              fontSize: 15.0,
            ),
          ),
          GestureDetector(
              onTap: () {
                // ProductSearchDelegate(productsProvider, UiUtils());
              },
              child: Icon(Icons.search_rounded)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: TextView(
              texto: value,
              fontWeight: FontWeight.w500,
              fontSize: 15.0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buttonCheckout(
      BuildContext context, String text, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(left: 30, right: 20, top: 35),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          minimumSize: const Size(40, 37),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
