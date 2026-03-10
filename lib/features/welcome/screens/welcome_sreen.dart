import 'package:flutter/material.dart';
import 'package:smartbuy/features/welcome/widgets/botton_next.dart';

import '../../../core/utils/text.dart';
import '../widgets/custom_image_banner.dart';
import '../widgets/image_back_ground.dart';

class WelCome extends StatelessWidget {
  const WelCome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const ImageBannerWelcome(),
          ImageBackground(
            stops: const [0.0, 4.4],
          ),
          const Padding(
            padding: EdgeInsets.only(left: 20, right: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  texto: 'Smartbuy',
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  textAlign: TextAlign.left,
                ),
                TextView(
                  texto:
                      'Tu guía de compras inteligente: compara, ahorra y elige con confianza.',
                  fontSize: 33,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  textAlign: TextAlign.left,
                ),
                SizedBox(
                  height: 25,
                ),
                ButtonNext()
              ],
            ),
          ),
        ],
      ),
    );
  }
}
