import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';
import 'package:smartbuy/features/get_products/domain/entities/optimal_product.dart';

import '../back_buttom.dart';
import '../text.dart';
import '../ui_utils.dart';

class OptimezedListScreen extends StatelessWidget {
  final AuthProvider authProvider;

  const OptimezedListScreen({super.key, required this.authProvider});

  @override
  Widget build(BuildContext context) {
    ProductsProvider productsProvider = Provider.of<ProductsProvider>(context);
    productsProvider.productForOptimalCar();
    UiUtils uiUtils = UiUtils();

    return Scaffold(
      appBar: AppBar(
        leading: backButton(context, Colors.black),
        backgroundColor: Colors.white,
        flexibleSpace: SafeArea(
          child: Center(
            child: SizedBox(
              width: uiUtils.screenWidth * 0.8,
              child: const Center(
                child: TextView(
                  texto: 'Lista Óptima',
                  fontSize: 17,
                ),
              ),
            ),
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        height: uiUtils.screenHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),
            const TextView(
              texto:
                  'Ahora te presento la selección ideal de productos en tu canasta, cuidadosamente elegidos de diferentes supermercados para asegurarte los precios más bajos disponibles',
              fontSize: 12,
            ),
            const SizedBox(height: 30),
            Container(
              height: uiUtils.screenHeight * 0.5,
              child: ListView(
                children: buildOptimizedCards(productsProvider.optimalProducts),
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(10),
              height: uiUtils.screenHeight * 0.15,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TextView(
                        texto: 'Total Original',
                        fontSize: 13,
                      ),
                      TextView(
                        texto:
                            '\$${productsProvider.getTotalSelectedProductsPrice(authProvider.currentSupermarket).ceil()}',
                        fontSize: 13,
                      ),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TextView(
                        texto: 'Total Optimo',
                        fontSize: 13,
                      ),
                      TextView(
                        texto:
                            '\$${productsProvider.totalPriceForOptimalCar().ceil()}',
                        fontSize: 13,
                      ),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TextView(
                        texto: 'Ahorras',
                        fontSize: 13,
                      ),
                      TextView(
                        texto:
                            '\$${productsProvider.totalPriceSaving(authProvider.currentSupermarket).ceil()}',
                        fontSize: 13,
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  List<Widget> buildOptimizedCards(List<OptimalProduct> optimalProducts) {
    return optimalProducts
        .map((product) => buildOptimizedCard(product))
        .toList();
  }

  Widget buildOptimizedCard(OptimalProduct product) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(product.img),
            ),
          ),
        ),
        title: TextView(
          texto: '${product.name} x (${product.quantity.toString()})',
          textStyle: TextStyle(
            fontSize: UiUtils().screenWidth * 0.04,
          ),
        ),
        subtitle: Text(product.market),
        trailing: TextView(
          texto: '\$${product.price}',
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
