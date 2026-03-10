import 'dart:ui';

import 'package:flutter/material.dart';

class ImageBannerWelcome extends StatelessWidget {
  const ImageBannerWelcome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 1.4, sigmaY: 1.4),
        child: Image.asset(
          'assets/images/welcome.png', // Ruta de la imagen en los activos
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }
}

class ImageBannerWelcome2 extends StatelessWidget {
  const ImageBannerWelcome2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 1.4, sigmaY: 1.4),
        child: Image.network(
          'https://firebasestorage.googleapis.com/v0/b/smartbuy-5ad17.appspot.com/o/Welcome%2FWelcome_2.png?alt=media&token=fec901d9-9438-4871-8500-ea5c3c1e7134', // Ruta de la imagen en los activos
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }
}
