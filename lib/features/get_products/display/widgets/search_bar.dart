import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:smartbuy/core/utils/text.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';

import '../../domain/entities/product.dart';

class ProductSearchDelegate extends SearchDelegate<List<Product>> {
  final UiUtils uiUtils;

  ProductSearchDelegate(this.uiUtils);
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, []);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    ProductsProvider productsProvider = Provider.of<ProductsProvider>(context);
    List<String> queryKeywords = query.toLowerCase().split(' ');

    final filteredProducts =
        productsProvider.productsByCategoryAndMarket.where((product) {
      return queryKeywords.every((keyword) =>
          product.name.toLowerCase().contains(keyword) ||
          product.marca.toLowerCase().contains(keyword));
    }).toList();
    AuthProvider authProvider =
        Provider.of<AuthProvider>(context, listen: false);

    return ListView.builder(
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final product = filteredProducts[index];

        return SizedBox(
          height: uiUtils.screenHeight * 0.1,
          width: uiUtils.screenWidth,
          child: Row(
            children: [
              SizedBox(
                height: uiUtils.screenHeight * 0.07,
                width: uiUtils.screenWidth * 0.09,
                child: Image.network(product.image1),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: uiUtils.screenWidth * 0.8,
                    child: TextView(
                      maxLines: 1,
                      texto: product.name,
                      fontSize: 12,
                      textAlign: TextAlign.left,
                      textStyle: const TextStyle(
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  TextView(
                    texto: product.marca,
                    fontSize: 12,
                    textAlign: TextAlign.left,
                    textStyle: const TextStyle(
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: uiUtils.screenWidth * 0.8,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextView(
                          texto: (authProvider.currentSupermarket == 'Jumbo')
                              ? '\$${product.precioJumbo}'
                              : (authProvider.currentSupermarket == 'Lider')
                                  ? '\$${product.precioLider}'
                                  : '\$${product.precioTottus}',
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                          fontSize: 15.0,
                        ),
                        (productsProvider.selectedProducts.contains(product))
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      productsProvider
                                          .decreaseQuantity(product);
                                      // productsProvider.setSelectedQuantity(product);
                                    },
                                    icon: const Icon(Icons.remove),
                                  ),
                                  Text('${product.quantity}'),
                                  IconButton(
                                    onPressed: () {
                                      productsProvider
                                          .increaseQuantity(product);
                                      // productsProvider.setSelectedQuantity(product);
                                    },
                                    icon: const Icon(Icons.add),
                                  ),
                                ],
                              )
                            : GestureDetector(
                                onTap: () {
                                  productsProvider.addProductsToMyList(product);
                                },
                                child: Container(
                                  height: uiUtils.screenHeight * 0.03,
                                  width: uiUtils.screenWidth * 0.25,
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
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    ProductsProvider productsProvider = Provider.of<ProductsProvider>(context);
    List<String> queryKeywords = query.toLowerCase().split(' ');

    final filteredProducts =
        productsProvider.productsByCategoryAndMarket.where((product) {
      return queryKeywords.every((keyword) =>
          product.name.toLowerCase().contains(keyword) ||
          product.marca.toLowerCase().contains(keyword));
    }).toList();

    AuthProvider authProvider =
        Provider.of<AuthProvider>(context, listen: false);

    return ListView.builder(
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final product = filteredProducts[index];

        return SizedBox(
          height: uiUtils.screenHeight * 0.15,
          width: uiUtils.screenWidth,
          child: Row(
            children: [
              SizedBox(
                  height: uiUtils.screenHeight * 0.09,
                  width: uiUtils.screenWidth * 0.09,
                  child: Image.network(product.image1)),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: uiUtils.screenWidth * 0.8,
                  child: TextView(
                    maxLines: 1,
                    texto: product.name,
                    fontSize: 12,
                    textAlign: TextAlign.left,
                    textStyle: const TextStyle(
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextView(
                  texto: product.marca,
                  fontSize: 12,
                  textAlign: TextAlign.left,
                  textStyle: const TextStyle(
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: uiUtils.screenWidth * 0.8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextView(
                        texto: (authProvider.currentSupermarket == 'Jumbo')
                            ? '\$${product.precioJumbo}'
                            : (authProvider.currentSupermarket == 'Lider')
                                ? '\$${product.precioLider}'
                                : '\$${product.precioTottus}',
                        color: Colors.black,
                        fontWeight: FontWeight.w300,
                        fontSize: 15.0,
                      ),
                      (productsProvider.selectedProducts.contains(product))
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    productsProvider.decreaseQuantity(product);
                                  },
                                  icon: const Icon(Icons.remove),
                                ),
                                Text('${product.quantity}'),
                                IconButton(
                                  onPressed: () {
                                    productsProvider.increaseQuantity(product);
                                  },
                                  icon: const Icon(Icons.add),
                                ),
                              ],
                            )
                          : GestureDetector(
                              onTap: () {
                                productsProvider.addProductsToMyList(product);
                              },
                              child: Container(
                                height: uiUtils.screenHeight * 0.03,
                                width: uiUtils.screenWidth * 0.25,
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
                  ),
                ),
              ]),
            ],
          ),
        );
      },
    );
  }
}

@override
ThemeData InputDecorationTheme(BuildContext context) {
  final theme = Theme.of(context);
  return theme.copyWith(
    appBarTheme: theme.appBarTheme.copyWith(
      titleTextStyle: const TextStyle(
          fontSize: 20, // Ajusta el tamaño de fuente del título del AppBar
          // Opcional, ajusta el peso de la fuente
          color: Colors.amber),
    ),
  );
}
