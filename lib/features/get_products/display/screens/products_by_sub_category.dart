import 'dart:developer';

import 'package:bottom_sheet/bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/get_categories/display/providers/categorie_provider.dart';

import '../../../../core/utils/back_buttom.dart';
import '../../../../core/utils/text.dart';
import '../../../auth/display/providers/auth_provider.dart';
import '../../../get_historial_list/display/providers/list_provider.dart';
import '../../domain/entities/product.dart';
import '../providers/products_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar.dart';

class ProductsBySubCategory extends StatefulWidget {
  final String categorySmartbuy;

  const ProductsBySubCategory({super.key, required this.categorySmartbuy});

  @override
  State<ProductsBySubCategory> createState() => _ProductsBySubCategorState();
}

class _ProductsBySubCategorState extends State<ProductsBySubCategory> {
  final ScrollController scrollController = ScrollController();
  late ProductsProvider productsProvider;
  late AuthProvider authProvider;
  late CategorieProvider categorieProvider;
  late String currentSubCategory;

  UiUtils uiUtils = UiUtils();

  bool isLoaded = false;
  bool isChangeSub = false;
  bool isScrollingToEnd = false;

  @override
  void initState() {
    super.initState();
    // Agrega un listener al controlador de scroll para detectar cuando se llega al final de la lista
    scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (!isScrollingToEnd &&
        scrollController.position.pixels ==
            scrollController.position.maxScrollExtent) {
      // Llegamos al final, carga más elementos
      _loadMoreProducts();
    }
  }

  void _loadMoreProducts() async {
    setState(() {
      isScrollingToEnd = true;
    });

    // Calcula el offset y el límite según la cantidad actual de productos cargados
    int offset = 0;
    int limit = 10;

    await productsProvider.loadMoreProductsBySubCategory(
        context, currentSubCategory, offset, limit);

    setState(() {
      isScrollingToEnd = false;
    });
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  void didChangeDependencies() async {
    if (!isLoaded) {
      isLoaded = true;
      productsProvider = Provider.of<ProductsProvider>(context);
      authProvider = Provider.of<AuthProvider>(context);
      categorieProvider = Provider.of<CategorieProvider>(context);
      await productsProvider.loadProductsByCategory(
          context, widget.categorySmartbuy);
      productsProvider.productsByCategoryAndMarket = productsProvider
          .productsByCategory
          .where(
              (product) => product.empresa == authProvider.currentSupermarket)
          .toList();
    }

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: backButton(context, Colors.black),
          title: TextView(
            texto: widget.categorySmartbuy,
            fontSize: 16,
            fontWeight: FontWeight.w300,
          ),
          actions: [
            IconButton(
                color: Colors.black,
                onPressed: () async {
                  showSearch(
                      context: context,
                      delegate: ProductSearchDelegate(uiUtils));
                },
                icon: const Icon(Icons.search_rounded))
          ],
        ),
        body: SizedBox(
          height: uiUtils.screenHeight,
          child: Column(
            children: [
              const SizedBox(height: 30),
              SizedBox(
                  height: uiUtils.screenHeight * 0.04,
                  width: uiUtils.screenWidth * 0.99,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categorieProvider.categories
                        .firstWhere((category) =>
                            category.name == widget.categorySmartbuy)
                        .subCategories
                        .length,
                    itemBuilder: (context, index) {
                      var subCategory = categorieProvider.categories
                          .firstWhere((category) =>
                              category.name == widget.categorySmartbuy)
                          .subCategories[index];

                      final isSelectedSub =
                          subCategory == productsProvider.selectedSubCategory;
                      // currentSubCategory = subCategory;

                      return GestureDetector(
                        onTap: () async {
                          setState(() {
                            isChangeSub = true;
                            currentSubCategory = subCategory;
                          });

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
                                        pathBackgroundColor:
                                            Color.fromARGB(255, 4, 245, 24)),
                                    SizedBox(height: 16),
                                    Text(
                                      'Cargando...',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                          await productsProvider
                              .changeSubCategoryAndLoadProducts(
                            context,
                            subCategory,
                            10,
                            0,
                          );
                          scrollController.animateTo(
                            0.0,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                          );
                          Navigator.of(context).pop();
                          setState(() {
                            isChangeSub = false;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: uiUtils.screenWidth * 0.03,
                              vertical: uiUtils.screenHeight * 0.001),
                          decoration: BoxDecoration(
                            border: isSelectedSub
                                ? Border(
                                    bottom: BorderSide(
                                        color: Color(0xe74243), width: 3))
                                : null,
                          ),
                          child: TextView(
                            texto: subCategory,
                            fontSize: 12,
                            color: isSelectedSub ? Colors.red : Colors.black,
                          ),
                        ),
                      );
                    },
                  )),
              Expanded(
                child: NotificationListener<ScrollNotification>(
                  onNotification: (ScrollNotification scrollInfo) {
                    if (scrollInfo is ScrollEndNotification) {
                      if (!isScrollingToEnd) {
                        // Actualiza la posición del controlador de scroll
                        scrollController.animateTo(
                          scrollController.position.maxScrollExtent,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      }
                    }
                    return true;
                  },
                  child: ProductsBySubCategoryView(
                    products: productsProvider.productsBySubCategory
                        .where((product) =>
                            product.empresa == authProvider.currentSupermarket)
                        .toList(),
                    productsProvider: productsProvider,
                    authProvider: authProvider,
                    scrollController: scrollController,
                  ),
                ),
              )
            ],
          ),
        ));
  }
}

class ProductsBySubCategoryView extends StatelessWidget {
  final List<Product> products;
  final ProductsProvider productsProvider;
  final AuthProvider authProvider;
  final ScrollController scrollController;

  const ProductsBySubCategoryView(
      {required this.products,
      Key? key,
      required this.productsProvider,
      required this.authProvider,
      required this.scrollController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: MasonryGridView.count(
          controller: scrollController,
          physics: const BouncingScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 35,
          itemCount: products.length,
          itemBuilder: (context, index) {
            // log(productsProvider.productsByCategoryAndMarket[0].name);
            final product = products[index];
            final isSelected =
                productsProvider.selectedProducts.contains(product);
            // log(product.category_smartbuy);
            return GestureDetector(
              onTap: () {
                _showProductDetailsBottomSheet(context, product);
              },
              child: ProductCard(
                product: product,
                isSelected: isSelected,
                onAddToSelected: () {
                  productsProvider.addProductsToMyList(product);
                },
              ),
            );
          }),
    );
  }

  void _showProductDetailsBottomSheet(
    BuildContext context,
    Product product,
  ) {
    // scrollController.animateTo(
    //   0.0,
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeOut,
    // );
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
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Mostrar la imagen centrada al inicio
              Center(
                child: Image.network(
                  product.image1,
                  width: UiUtils().screenWidth * 0.3,
                  height: UiUtils().screenHeight * 0.1,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 16),

              TextView(
                texto: product.name,
                maxLines: 2,
                fontSize: 19,
                fontWeight: FontWeight.w800,
                textAlign: TextAlign.left,
                textStyle: const TextStyle(
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(height: 8),

              // Formato, empresa, marca y precio
              TextView(
                texto: (authProvider.currentSupermarket == 'Jumbo')
                    ? product.formatoJumbo
                    : (authProvider.currentSupermarket == 'Lider')
                        ? product.formatoLider
                        : product.formatoTottus,
                color: Colors.black,
                fontWeight: FontWeight.w300,
                fontSize: 13.0,
                textAlign: TextAlign.left,
              ),
              Text(
                product.empresa,
                style: TextStyle(fontSize: 16),
              ),
              TextView(
                texto: (authProvider.currentSupermarket == 'Jumbo')
                    ? product.marcaJumbo
                    : (authProvider.currentSupermarket == 'Lider')
                        ? product.marcaLider
                        : product.marcaTottus,
                color: Colors.black,
                fontWeight: FontWeight.w300,
                fontSize: 13.0,
                textAlign: TextAlign.left,
              ),
              TextView(
                texto: (authProvider.currentSupermarket == 'Jumbo')
                    ? '\$${product.precioJumbo}'
                    : (authProvider.currentSupermarket == 'Lider')
                        ? '\$${product.precioLider}'
                        : '\$${product.precioTottus}',
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 15.0,
                textAlign: TextAlign.left,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  (productsProvider.selectedProducts.contains(product))
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                productsProvider.decreaseQuantity(product);
                                // productsProvider.setSelectedQuantity(product);
                              },
                              icon: Icon(Icons.remove),
                            ),
                            Text('${product.quantity}'),
                            IconButton(
                              onPressed: () {
                                productsProvider.increaseQuantity(product);
                                // productsProvider.setSelectedQuantity(product);
                              },
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        )
                      : GestureDetector(
                          onTap: () {
                            productsProvider.addProductsToMyList(product);
                            context.pop();
                          },
                          child: Container(
                            height: UiUtils().screenHeight * 0.03,
                            width: UiUtils().screenWidth * 0.25,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.red,
                            ),
                            child: const Center(
                              child: Text(
                                'Añadir',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                ],
              )
            ],
          ),
        );
      },
    );
    // .whenComplete(() {
    //   // Reactivar el desplazamiento después de cerrar el BottomSheet
    //   scrollController.animateTo(
    //     scrollController.position.maxScrollExtent,
    //     duration: const Duration(milliseconds: 300),
    //     curve: Curves.easeOut,
    //   );
    // });
  }
}
