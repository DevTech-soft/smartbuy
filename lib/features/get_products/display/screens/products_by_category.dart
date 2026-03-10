import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';

import '../../../../core/utils/back_buttom.dart';
import '../../../../core/utils/text.dart';
import '../../../auth/display/providers/auth_provider.dart';
import '../providers/products_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar.dart';

class ProductsByCategoryScreen extends StatefulWidget {
  final String categorySmartbuy;

  const ProductsByCategoryScreen({super.key, required this.categorySmartbuy});

  @override
  State<ProductsByCategoryScreen> createState() =>
      _ProductsByCategoryScreenState();
}

class _ProductsByCategoryScreenState extends State<ProductsByCategoryScreen> {
  final ScrollController scrollController = ScrollController();
  late ProductsProvider productsProvider;
  late AuthProvider authProvider;
  UiUtils uiUtils = UiUtils();
  bool isLoaded = false;

  @override
  void didChangeDependencies() async {
    if (!isLoaded) {
      isLoaded = true;
      productsProvider = Provider.of<ProductsProvider>(context);
      authProvider = Provider.of<AuthProvider>(context);
      // productsProvider.productsByCategoryAndMarket = productsProvider
      //     .productsByCategory
      //     .where(
      //         (product) => product.empresa == authProvider.currentSupermarket)
      //     .toList();
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    // final textStyles = Theme.of(context).textTheme;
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
              onPressed: () {
                showSearch(
                    context: context, delegate: ProductSearchDelegate(uiUtils));
              },
              icon: const Icon(Icons.search_rounded))
        ],
      ),
      body: ProductsCategoryView(
          scrollController: scrollController,
          productsProvider: productsProvider),
    );
  }
}

class ProductsCategoryView extends StatelessWidget {
  const ProductsCategoryView({
    super.key,
    required this.scrollController,
    required this.productsProvider,
  });

  final ScrollController scrollController;
  final ProductsProvider productsProvider;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: MasonryGridView.count(
          controller: scrollController,
          physics: const BouncingScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 35,
          itemCount: productsProvider.productsByCategory.length,
          itemBuilder: (context, index) {
            log(productsProvider.productsByCategory[0].name);
            final product = productsProvider.productsByCategory[index];
            // final isSelected =
            //     productsProvider.selectedProducts.contains(product);
            // log(product.category_smartbuy);
            return ProductCard(
              product: product,
              // isSelected: isSelected,
              onAddToSelected: () {
                productsProvider.addProductsToMyList(product);
              },
            );
          }),
    );
  }
}
