import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/get_products/display/providers/products_provider.dart';

import '../../../../core/utils/text.dart';
import '../../domain/entities/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool? isSelected;
  final VoidCallback? onAddToSelected;

  const ProductCard({
    super.key,
    required this.product,
    this.isSelected,
    this.onAddToSelected,
  });

  @override
  Widget build(BuildContext context) {
    UiUtils uiUtils = UiUtils();
    AuthProvider authProvider = Provider.of<AuthProvider>(context);
    ProductsProvider productsProvider = Provider.of<ProductsProvider>(context);

    return Container(
      height: uiUtils.screenHeight * 0.25,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            height: uiUtils.screenHeight * 0.08,
            child: product.image1 != ''
                ? _ImageViewer(image: product.image1)
                : Image.asset('assets/images/no_image.png'),
          ),
          TextView(
            texto: product.name,
            maxLines: 2,
            fontSize: 15,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.left,
            textStyle: const TextStyle(
              overflow: TextOverflow.ellipsis,
            ),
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
            fontWeight: FontWeight.w300,
            fontSize: 12.0,
            textAlign: TextAlign.left,
          ),
          (isSelected!)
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
                  onTap: onAddToSelected,
                  child: Container(
                    height: uiUtils.screenHeight * 0.03,
                    width: uiUtils.screenWidth * 0.25,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isSelected! ? Colors.green : Colors.red,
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
    );
  }
}

class _ImageViewer extends StatelessWidget {
  final String image;
  const _ImageViewer({required this.image});

  @override
  Widget build(BuildContext context) {
    final isValidUrl = Uri.tryParse(image)?.hasScheme ?? false;

    if (!isValidUrl) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          'assets/images/no_image.png',
          fit: BoxFit.cover,
          height: 200,
        ),
      );
    } else {
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: FadeInImage(
          fit: BoxFit.cover,
          // height: 160,
          fadeOutDuration: const Duration(milliseconds: 100),
          fadeInDuration: const Duration(milliseconds: 200),
          image: NetworkImage(image, scale: 1.0),
          placeholder: const AssetImage('assets/loaders/bottle-loader.gif'),
        ),
      );
    }
  }
}
