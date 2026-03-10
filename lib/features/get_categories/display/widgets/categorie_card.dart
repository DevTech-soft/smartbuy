import 'package:flutter/material.dart';
import 'package:smartbuy/core/utils/text.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';

import '../../domain/entities/category.dart';

class CategorieCard extends StatelessWidget {
  final Categorie category;
  final VoidCallback onTap;
  final UiUtils uiUtils;

  const CategorieCard({
    super.key,
    required this.category,
    required this.onTap,
    required this.uiUtils,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          _ImageViewer(
            image: category.image1,
            uiUtils: uiUtils,
          ),
          const SizedBox(
            height: 5,
          ),
          TextView(
            texto: category.name,
            fontSize: 14,
            fontWeight: FontWeight.w300,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }
}

class _ImageViewer extends StatelessWidget {
  final String image;
  final UiUtils uiUtils;
  const _ImageViewer({required this.image, required this.uiUtils});

  @override
  Widget build(BuildContext context) {
    final isValidUrl = Uri.tryParse(image)?.hasScheme ?? false;
    if (!isValidUrl) {
      return Container(
        height: uiUtils.screenHeight * 0.15,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            'assets/images/no_image.png',
            fit: BoxFit.cover,
            // height: 100,
          ),
        ),
      );
    } else {
      return Container(
        height: uiUtils.screenHeight * 0.15,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: FadeInImage(
            fit: BoxFit.cover,
            // height: 140,
            fadeOutDuration: const Duration(milliseconds: 100),
            fadeInDuration: const Duration(milliseconds: 200),
            image: NetworkImage(image, scale: 1.0),
            placeholder: const AssetImage('assets/loaders/bottle-loader.gif'),
          ),
        ),
      );
    }
  }
}
