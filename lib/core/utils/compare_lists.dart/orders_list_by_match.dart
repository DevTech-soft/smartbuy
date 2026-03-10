import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/text.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/auth/domain/entities/market.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';

import '../back_buttom.dart';

class OrderPageByMatch extends StatefulWidget {
  final ProductsProvider productsProvider;

  const OrderPageByMatch({Key? key, required this.productsProvider})
      : super(key: key);

  @override
  State<OrderPageByMatch> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPageByMatch> {
  bool isLoad = false;
  late AuthProvider authProvider;
  UiUtils uiUtils = UiUtils();
  List<bool> isShowingList = [];
  @override
  void didChangeDependencies() {
    if (!isLoad) {
      isLoad = true;
      authProvider = Provider.of<AuthProvider>(context);
      isShowingList = List.generate(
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
                              .getPricesForProdustInCeckListMatch(
                                  authProvider.currentSupermarket)
                              .ceil()
                              .toString();
                        } else {
                          title = superMarket;
                          value = widget.productsProvider
                              .getPricesForProdustInCeckListMatch(superMarket)
                              .ceil()
                              .toString();
                        }

                        return buildCardList(title, value, () {
                          setState(() {
                            authProvider.selectedSupermarketIndex = index;
                            isShowingList[index] = !isShowingList[index];
                          });
                        }, market, index);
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

  buildCardList(
    String title,
    String value,
    VoidCallback onTapView,
    Market supermarket,
    int index,
  ) {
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
          Text(title,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
                    '${widget.productsProvider.getLenghtForProdustInCeckListMatch(supermarket.name)} productos',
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
          if (isShowingList[index]
              // &&
              // index == authProvider.selectedSupermarketIndex
              )
            TextView(
              texto: widget.productsProvider
                  .getNamesForProdustInCeckListMatch(supermarket.name),
              color: Colors.black,
              fontWeight: FontWeight.w300,
              fontSize: 15.0,
            ),
          const SizedBox(height: 10),
          Center(
            child: GestureDetector(
              onTap: onTapView,
              child: TextView(
                texto: (isShowingList[index]) ? 'Ocultar Lista ' : 'Ver Lista',
                fontSize: 13,
                color: Colors.red,
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Center(
          //   child: GestureDetector(
          //     child: Container(
          //       height: uiUtils.screenHeight * 0.05,
          //       width: uiUtils.screenWidth * 0.6,
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(10),
          //         color: Colors.black87,
          //       ),
          //       child: const Center(
          //         child: Text(
          //           'Guardar Lista',
          //           style: TextStyle(color: Colors.white),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
