import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/text.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/auth/domain/entities/market.dart';
import 'package:smartbuy/features/get_historial_list/data/models/list.dart';
import 'package:smartbuy/features/get_historial_list/display/providers/list_provider.dart';
import 'package:smartbuy/features/get_historial_list/domain/entities/list.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';
import 'package:smartbuy/features/get_products/domain/entities/product.dart';

import '../back_buttom.dart';

class OrderPage extends StatefulWidget {
  final ProductsProvider productsProvider;

  const OrderPage({Key? key, required this.productsProvider}) : super(key: key);

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  bool isLoad = false;
  List<bool> isSavingList = [];
  late AuthProvider authProvider;
  late ListProvider listProvider;
  late ProductsProvider productsProvider;
  UiUtils uiUtils = UiUtils();
  List<bool> isShowingList = [];
  @override
  void didChangeDependencies() {
    if (!isLoad) {
      isLoad = true;
      authProvider = Provider.of<AuthProvider>(context);
      listProvider = Provider.of<ListProvider>(context);
      productsProvider = Provider.of<ProductsProvider>(context);
      isShowingList = List.generate(
        authProvider.availableSupermarkets.length,
        (index) => false,
      );
      isSavingList = List.generate(
        authProvider.availableSupermarkets.length,
        (index) => false,
      );
    }

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: backButton(context, Colors.black),
          backgroundColor: Colors.white,
          flexibleSpace: SafeArea(
            child: Center(
              child: SizedBox(
                width: uiUtils.screenWidth * 0.8,
                child: const Center(
                  child: TextView(
                    texto: 'Comparando Listas',
                    fontSize: 17,
                  ),
                ),
              ),
            ),
          ),
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Datos de las listas',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: uiUtils.screenHeight * 0.8,
                    child: ListView.builder(
                      itemCount: authProvider.availableSupermarkets.length,
                      itemBuilder: (context, index) {
                        final selectedIndex = authProvider.availableSupermarkets
                            .indexWhere((market) =>
                                market.name == authProvider.currentSupermarket);

                        if (selectedIndex > 0) {
                          final selectedMarket = authProvider
                              .availableSupermarkets
                              .removeAt(selectedIndex);
                          authProvider.availableSupermarkets
                              .insert(0, selectedMarket);
                        }
                        Market market =
                            authProvider.availableSupermarkets[index];
                        String superMarket = market.name;
                        String title;
                        String value = '';

                        if (superMarket == authProvider.currentSupermarket) {
                          title = authProvider.currentSupermarket;
                          value = widget.productsProvider
                              .getTotalSelectedProductsPrice(
                                  authProvider.currentSupermarket)
                              .ceil()
                              .toString();
                        } else {
                          title = superMarket;
                          value = widget.productsProvider
                              .getTotalSelectedProductsPriceForOtherSupermarket(
                                  superMarket)
                              .ceil()
                              .toString();
                        }

                        return buildCardList(
                            title,
                            value,
                            () {
                              setState(() {
                                authProvider.selectedSupermarketIndex = index;
                                isShowingList[index] = !isShowingList[index];
                              });
                            },
                            market,
                            index,
                            () async {
                              setState(() {
                                authProvider.selectedSupermarketIndex = index;
                                isSavingList[index] = !isSavingList[index];
                              });
                              final listToSave = ShoppingListModel(
                                userid: authProvider.userAuth!.id!,
                                marketName: title,
                                marketAddress: market.address,
                                productsList: widget.productsProvider
                                    .getNamesForProdustInCeckList(market.name)
                                    .split('-')
                                    .where((product) => product.isNotEmpty)
                                    .toList(),
                                price: int.parse(value).toInt(),
                              );
                              log('Datos a enviar: ${listToSave.toJson()}');
                              await listProvider.saveList(context, listToSave);
                              // await listProvider.getHistorial(context);
                            },
                            () {
                              // showGeneralDialog(
                              //   context: context,
                              //   barrierDismissible: true,
                              //   barrierLabel: MaterialLocalizations.of(context)
                              //       .modalBarrierDismissLabel,
                              //   barrierColor: Colors.black.withOpacity(0.5),
                              //   transitionDuration:
                              //       const Duration(milliseconds: 300),
                              //   pageBuilder: (context, animation1, animation2) {
                              //     return Align(
                              //         alignment: Alignment.bottomCenter,
                              //         child: buildSuggestion(context, title));
                              //   },
                              // );
                            });
                      },
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildSuggestion(BuildContext context, String market) {
    List<Product> productsToSuggest = productsProvider.products
        .where((element) => element.empresa == market)
        .toList();
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height * 0.5,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
        ),
        child: ListView.builder(
          itemCount: productsToSuggest.length,
          itemBuilder: (context, index) {
            var productSuggest = productsToSuggest[index];
            return Column(
              children: [
                Text(
                  productSuggest.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  productSuggest.empresa,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
              ],
            );
          },
        ),
      ),
    );
  }

  buildCardList(
      String title,
      String value,
      VoidCallback onTapView,
      Market supermarket,
      int index,
      VoidCallback onTapSave,
      VoidCallback onTapSug) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              // title != authProvider.currentSupermarket
              //     ? GestureDetector(
              //         onTap: onTapSug,
              //         child: Icon(
              //           Icons.search,
              //           size: uiUtils.screenWidth * 0.08,
              //           color: Colors.grey,
              //         ),
              //       )
              //     : const SizedBox(),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.location_on,
                size: uiUtils.screenWidth * 0.04,
                color: Colors.grey,
              ),
              TextView(
                texto: supermarket.address,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              )
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextView(
                texto:
                    '${widget.productsProvider.getLenghtForProdustInCeckList(supermarket.name)} productos',
                fontSize: 12,
              ),
              TextView(
                texto: '\$ $value',
                fontSize: 13,
                fontWeight: FontWeight.normal,
              ),
            ],
          ),
          const Divider(),
          if (isShowingList[index])
            TextView(
              texto: widget.productsProvider
                  .getNamesForProdustInCeckList(supermarket.name),
              color: Colors.black,
              fontWeight: FontWeight.w300,
              fontSize: 15.0,
            ),
          const SizedBox(height: 10),
          Center(
            child: GestureDetector(
              onTap: onTapView,
              child: TextView(
                texto: (isShowingList[index]
                    // &&
                    //         index == authProvider.selectedSupermarketIndex
                    )
                    ? 'Ocultar Lista '
                    : 'Ver Lista',
                fontSize: 13,
                color: Colors.red,
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: GestureDetector(
              onTap: onTapSave,
              child: Container(
                height: uiUtils.screenHeight * 0.05,
                width: uiUtils.screenWidth * 0.6,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isSavingList[index] ? Colors.green : Colors.black87),
                child: Center(
                  child: Text(
                    isSavingList[index] ? 'Guardada' : 'Guardar Lista',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
