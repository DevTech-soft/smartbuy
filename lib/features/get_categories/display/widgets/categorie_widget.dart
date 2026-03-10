import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/get_categories/display/providers/categorie_provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:smartbuy/features/get_categories/display/widgets/categorie_card.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';
import 'package:smartbuy/features/get_products/display/screens/products_by_sub_category.dart';

class CategorieWidget extends StatefulWidget {
  const CategorieWidget({super.key});

  @override
  State<CategorieWidget> createState() => _CategorieWidgetState();
}

class _CategorieWidgetState extends State<CategorieWidget> {
  bool isLoaded = false;
  late CategorieProvider categorieProvider;
  late ProductsProvider productsProvider;
  UiUtils uiUtils = UiUtils();
  @override
  void didChangeDependencies() {
    if (!isLoaded) {
      isLoaded = true;
      categorieProvider = Provider.of<CategorieProvider>(context);
      productsProvider = Provider.of<ProductsProvider>(context);
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: uiUtils.screenHeight * 0.99,
      child: MasonryGridView.count(
          physics: const BouncingScrollPhysics(),
          crossAxisCount: 3,
          mainAxisSpacing: 20,
          crossAxisSpacing: 35,
          itemCount: categorieProvider.categories.length,
          itemBuilder: (context, index) {
            final categorie = categorieProvider.categories[index];
            return CategorieCard(
              category: categorie,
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
                              indicatorType: Indicator.ballClipRotatePulse,
                              colors: [Color.fromARGB(255, 4, 245, 24)],
                              strokeWidth: 2,
                              backgroundColor: Colors.transparent,
                              pathBackgroundColor:
                                  Color.fromARGB(255, 4, 245, 24)),
                          SizedBox(height: 16),
                          Text(
                            'Cargando productos...',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    );
                  },
                );
                log(categorie.subCategories.toString());

                await productsProvider.changeSubCategoryAndLoadProducts(
                    context, categorie.subCategories[0], 10, 0);

                Navigator.of(context).pop(); // Cerrar el diálogo

                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => ProductsBySubCategory(
                    categorySmartbuy: categorie.name,
                  ),
                ));

                // log('categoria para ${categorie.name}');
                // log(productsProvider.productsByCategory.length.toString());
              },
              uiUtils: uiUtils,
            );
          }),
    );
  }
}
