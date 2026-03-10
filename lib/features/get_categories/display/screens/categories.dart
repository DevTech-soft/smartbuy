import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/text.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/get_historial_list/display/providers/list_provider.dart';

import '../../../../core/utils/side_menus/side_menu_user.dart';
import '../../../auth/display/providers/auth_provider.dart';
import '../../../get_products/display/providers/products_provider.dart';
import '../../domain/entities/basket.dart';
import '../providers/categorie_provider.dart';

import '../widgets/categorie_widget.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  bool isLoaded = false;
  late AuthProvider authProvider;
  late CategorieProvider categorieProvider;
  late ProductsProvider productsProvider;
  late ListProvider listProvider;
  List<Basket> desayunoList = [];
  List<Basket> abarrotesList = [];
  List<Basket> familiarList = [];
  List<Basket> otherBasketDes = [];
  List<Basket> otherBasketAbrr = [];
  List<Basket> otherListFam = [];
  int _currentPage = 0;
  final PageController _pageController = PageController(initialPage: 0);
  late Timer _timer;
  List<String> banners = [
    'assets/images/banner1.jpeg',
    'assets/images/banner2.jpeg',
    'assets/images/banner3.jpeg'
  ];
  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentPage < banners.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void didChangeDependencies() async {
    if (!isLoaded) {
      isLoaded = true;
      authProvider = Provider.of<AuthProvider>(context);
      listProvider = Provider.of<ListProvider>(context);
      categorieProvider =
          Provider.of<CategorieProvider>(context, listen: false);
      productsProvider = Provider.of<ProductsProvider>(context);
      await categorieProvider.getCategories(authProvider.storedToken!);
      await categorieProvider.getBaskets(
          authProvider.storedToken!, authProvider.currentSupermarket);
      await listProvider.getHistorial(context);
      desayunoList = categorieProvider.basketRec
          .where((element) => element.name == 'Canasta Desayuno')
          .toList();
      abarrotesList = categorieProvider.basketRec
          .where((element) => element.name == 'Canasta Abarrotes')
          .toList();

      familiarList = categorieProvider.basketRec
          .where((element) => element.name == 'Canasta Familiar')
          .toList();
//llamar las canastas para el otro supermercado

      await categorieProvider.getOtherBaskets(authProvider.storedToken!,
          authProvider.currentSupermarket == 'Jumbo' ? 'Lider' : 'Jumbo');
      otherBasketDes = categorieProvider.otherBasket
          .where((element) => element.name == 'Canasta Desayuno')
          .toList();
      otherBasketAbrr = categorieProvider.otherBasket
          .where((element) => element.name == 'Canasta Abarrotes')
          .toList();
      otherListFam = categorieProvider.otherBasket
          .where((element) => element.name == 'Canasta Familiar')
          .toList();
      _startAutoScroll();
    }
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    UiUtils uiUtils = UiUtils();
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      drawer: SideMenuUser(scaffoldKey: scaffoldKey),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const TextView(
              texto: 'Bienvenido',
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.shopping_cart),
                TextView(
                  texto:
                      'x${productsProvider.getLenghtForProdustInCeckList(authProvider.currentSupermarket)} - ',
                  fontWeight: FontWeight.w400,
                  fontSize: uiUtils.screenWidth * 0.04,
                ),
                TextView(
                  texto:
                      '\$${productsProvider.getTotalSelectedProductsPrice(authProvider.currentSupermarket).ceil()}',
                  fontWeight: FontWeight.w400,
                  fontSize: uiUtils.screenWidth * 0.04,
                ),
              ],
            ),
          ],
        ),
        // actions: [
        //   IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded))
        // ],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: uiUtils.screenHeight * 0.010),
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  SizedBox(
                    height: uiUtils.screenHeight * 0.15,
                    width: uiUtils.screenWidth,
                    child: PageView.builder(
                        controller: _pageController,
                        scrollDirection: Axis.horizontal,
                        itemCount: banners.length,
                        onPageChanged: (int page) {
                          setState(() {
                            _currentPage = page;
                          });
                        },
                        itemBuilder: (context, index) {
                          return buildBannerAdds(uiUtils, banners[index]);
                        }),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: banners.map((image) {
                      int index = banners.indexOf(image);
                      return Container(
                        width: 8.0,
                        height: 8.0,
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _currentPage == index
                              ? Colors.blue // Color activo
                              : Colors.grey, // Color inactivo
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              SizedBox(
                height: uiUtils.screenHeight * 0.030,
              ),
              const CategorieWidget(),
              const Divider(),
              const TextView(texto: 'Recomendado Desayuno', fontSize: 15),
              SizedBox(height: uiUtils.screenHeight * 0.020),
              Container(
                width: uiUtils.screenWidth,
                height: uiUtils.screenHeight * 0.23,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: desayunoList.length,
                  itemBuilder: (context, index) {
                    return buildBannerBaskets(
                        uiUtils, desayunoList[index], otherBasketDes[index]);
                  },
                ),
              ),
              const Divider(),
              const TextView(texto: 'Recomendado Abarrotes', fontSize: 15),
              SizedBox(height: uiUtils.screenHeight * 0.020),
              Container(
                width: uiUtils.screenWidth,
                height: uiUtils.screenHeight * 0.23,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: abarrotesList.length,
                  itemBuilder: (context, index) {
                    return buildBannerBaskets(
                        uiUtils, abarrotesList[index], otherBasketAbrr[index]);
                  },
                ),
              ),
              const Divider(),
              const TextView(texto: 'Recomendado Familiar', fontSize: 15),
              SizedBox(height: uiUtils.screenHeight * 0.020),
              Container(
                width: uiUtils.screenWidth,
                height: uiUtils.screenHeight * 0.23,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: familiarList.length,
                  itemBuilder: (context, index) {
                    return buildBannerBaskets(
                        uiUtils, familiarList[index], otherListFam[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   label: const Text(''),
      //   icon: const Icon( Icons.add ),
      //   onPressed: () {},
      // ),
    );
  }

  buildBannerAdds(UiUtils uiUtils, String image) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      height: uiUtils.screenHeight * 0.15,
      width: uiUtils.screenWidth * 0.90,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.grey,
          image: DecorationImage(fit: BoxFit.cover, image: AssetImage(image))),
    );
  }

  buildBannerBaskets(UiUtils uiUtils, Basket basket, Basket otherb) {
    return GestureDetector(
      onTap: () {
        _showProductDetailsBottomSheet(context, basket, otherb);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        height: uiUtils.screenHeight * 0.12,
        width: uiUtils.screenWidth * 0.90,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10), color: Colors.white),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Container(
              height: uiUtils.screenHeight * 0.18,
              width: uiUtils.screenWidth * 0.4,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                      fit: BoxFit.cover, image: NetworkImage(basket.image))),
            ),
            Column(
              children: [
                const SizedBox(height: 30),
                TextView(texto: basket.name, fontSize: 15),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 20, top: 10),
                  height: uiUtils.screenHeight * 0.17,
                  width: uiUtils.screenWidth * 0.4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                        maxLines: 4,
                        texto:
                            'Contiene: ${basket.products.map((productDetail) => productDetail['name']).join(', ')}',
                        fontSize: uiUtils.screenWidth * 0.01,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey,
                        textStyle:
                            const TextStyle(overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextView(
                            texto:
                                '\$${basket.products.fold(0, (sum, productDetail) => sum + (productDetail['precio'] as num).toInt())}',
                            fontSize: 15,
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showProductDetailsBottomSheet(
      BuildContext context, Basket basket, Basket otherb) async {
    log(otherBasketDes[0].products.toString());

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          height: UiUtils().screenHeight,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mostrar la imagen centrada al inicio
                Center(
                  child: Image.network(
                    basket.image,
                    width: UiUtils().screenWidth * 0.3,
                    height: UiUtils().screenHeight * 0.1,
                    fit: BoxFit.fill,
                  ),
                ),
                const SizedBox(height: 16),

                TextView(
                  texto: basket.name,
                  maxLines: 2,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  textAlign: TextAlign.left,
                  textStyle: const TextStyle(
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 8),

                // Formato, empresa, marca y precio

                Text(
                  basket.market,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                TextView(
                  texto:
                      'Contiene: ${basket.products.map((productDetail) => productDetail['name']).join(', ')}',
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  textAlign: TextAlign.left,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextView(
                      texto:
                          '\$${basket.products.fold(0, (sum, productDetail) => sum + (productDetail['precio'] as num).toInt())}',
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 15.0,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
                Divider(),
                const Text('Canastas recomendadas de otros supermercados'),
                const SizedBox(height: 30),
                Center(
                  child: Image.network(
                    otherb.image,
                    width: UiUtils().screenWidth * 0.3,
                    height: UiUtils().screenHeight * 0.1,
                    fit: BoxFit.fill,
                  ),
                ),
                const SizedBox(height: 16),

                TextView(
                  texto: otherb.name,
                  maxLines: 2,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  textAlign: TextAlign.left,
                  textStyle: const TextStyle(
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 8),

                Text(
                  otherb.market,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                TextView(
                  texto:
                      'Contiene: ${otherb.products.map((productDetail) => productDetail['name']).join(', ')}',
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  textAlign: TextAlign.left,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextView(
                      texto:
                          '\$${otherb.products.fold(0, (sum, productDetail) => sum + (productDetail['precio'] as num).toInt())}',
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 15.0,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
                // Row(
                //   children: [
                //     Text(authProvider.currentSupermarket == 'Jumbo'
                //         ? 'precio Jumbo:'
                //             '\$${otherb.products.fold(0, (sum, productDetail) => sum + (productDetail['precio'] as num).toInt())}'
                //         : 'precio Lider:'
                //             '\$${otherb.products.fold(0, (sum, productDetail) => sum + (productDetail['precio'] as num).toInt())}')
                //   ],
                // )
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.end,
                //   children: [
                //     (productsProvider.selectedProducts.contains(product))
                //         ? Row(
                //             mainAxisAlignment: MainAxisAlignment.center,
                //             children: [
                //               IconButton(
                //                 onPressed: () {
                //                   productsProvider.decreaseQuantity(product);
                //                   // productsProvider.setSelectedQuantity(product);
                //                 },
                //                 icon: Icon(Icons.remove),
                //               ),
                //               Text('${product.quantity}'),
                //               IconButton(
                //                 onPressed: () {
                //                   productsProvider.increaseQuantity(product);
                //                   // productsProvider.setSelectedQuantity(product);
                //                 },
                //                 icon: const Icon(Icons.add),
                //               ),
                //             ],
                //           )
                //         : GestureDetector(
                //             onTap: () {
                //               productsProvider.addProductsToMyList(product);
                //               context.pop();
                //             },
                //             child: Container(
                //               height: UiUtils().screenHeight * 0.03,
                //               width: UiUtils().screenWidth * 0.25,
                //               decoration: BoxDecoration(
                //                 borderRadius: BorderRadius.circular(10),
                //                 color: Colors.red,
                //               ),
                //               child: const Center(
                //                 child: Text(
                //                   'Añadir',
                //                   style: TextStyle(
                //                     color: Colors.white,
                //                     fontWeight: FontWeight.bold,
                //                   ),
                //                 ),
                //               ),
                //             ),
                //           ),
                //   ],
                // )
              ],
            ),
          ),
        );
      },
    );
  }
}
