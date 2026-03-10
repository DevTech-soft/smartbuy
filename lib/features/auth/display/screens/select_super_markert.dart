import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/auth/display/screens/select_super_market_compare.dart';

import '../../../../core/utils/filled_button.dart';
import '../../../../core/utils/text.dart';
import '../providers/auth_provider.dart';

class SelectSuperMarkertScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: TextView(
          texto: 'Selecciona tu supermercado Favorito',
          fontWeight: FontWeight.bold,
          fontSize: UiUtils().screenWidth * 0.040,
        ),
      ),
      body: SupermarketList(),
    );
  }
}

class SupermarketList extends StatefulWidget {
  @override
  _SupermarketListState createState() => _SupermarketListState();
}

class _SupermarketListState extends State<SupermarketList> {
  bool isSelectedBottom = false;
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final availableSupermarkets = authProvider.availableSupermarkets;

    return FutureBuilder(
      future: authProvider.findNearestSuperMarket(),
      builder: (context, snapshot) {
        if (availableSupermarkets.isNotEmpty) {
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: availableSupermarkets.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedIndex;
                    return buildCardMarket(
                      context,
                      availableSupermarkets[index].imgs!,
                      availableSupermarkets[index].name,
                      () {
                        setState(() {
                          isSelectedBottom = !isSelected;
                          selectedIndex = isSelected ? -1 : index;
                        });
                      },
                      isSelected ? Colors.red : Colors.white,
                    );
                  },
                ),
              ),
              SizedBox(
                width: UiUtils().screenWidth * 0.34,
                height: 55,
                child: CustomFilledButton(
                  text: 'Continuar',
                  buttonColor: isSelectedBottom ? Colors.red : Colors.grey,
                  onPressed: () {
                    if (isSelectedBottom && selectedIndex >= 0) {
                      final selectedSupermarket =
                          availableSupermarkets[selectedIndex];
                      authProvider.selectedSupermarket =
                          selectedSupermarket.name;
                      authProvider.finalSuperMarket.add(selectedSupermarket);
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SelectCompareMarket(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('Seleccione al menos un supermercados.'),
                        ),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: 30)
            ],
          );
        } else {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LoadingIndicator(
                  indicatorType: Indicator.ballClipRotatePulse,
                  colors: [Color.fromARGB(255, 255, 0, 0)],
                  strokeWidth: 2,
                  backgroundColor: Colors.transparent,
                  pathBackgroundColor: Color.fromARGB(164, 255, 0, 0),
                ),
                SizedBox(height: 16),
                Text(
                  'Cargando Supermercados...',
                  style: TextStyle(color: Colors.black),
                ),
              ],
            ),
          );
        }
      },
    );
  }

  Widget buildCardMarket(BuildContext context, String image, String name,
      VoidCallback customTap, Color selectedColor) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: customTap,
      child: Container(
        height: 200, // Altura deseada de la tarjeta
        width: size.width * 0.9, // Ancho deseado de la tarjeta
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          color: selectedColor,
          borderRadius: BorderRadius.circular(15), // Bordes redondeados
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: 100, // Altura de la imagen
              width: 100, // Ancho de la imagen
              fit: BoxFit.contain,
            ),
            SizedBox(height: 10),
            Text(
              name,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black, // Color del nombre del supermercado
              ),
            ),
          ],
        ),
      ),
    );
  }
}
