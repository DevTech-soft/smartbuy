import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/filled_button.dart';
import '../../../../core/utils/text.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../domain/entities/market.dart';
import '../providers/auth_provider.dart';

class SelectCompareMarket extends StatefulWidget {
  const SelectCompareMarket({Key? key}) : super(key: key);

  @override
  State<SelectCompareMarket> createState() => _SelectCompareMarketState();
}

class _SelectCompareMarketState extends State<SelectCompareMarket> {
  late AuthProvider authProvider;
  UiUtils uiUtils = UiUtils();
  List<bool> isSelectedMarket = [];

  @override
  void initState() {
    super.initState();
    authProvider = Provider.of<AuthProvider>(context, listen: false);
    isSelectedMarket = List.generate(
      authProvider.availableSupermarkets.length,
      (index) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(
            color: Colors.black,
            onPressed: () {
              authProvider.finalSuperMarket.clear();
              Navigator.pop(context);
            },
          ),
          backgroundColor: Colors.white,
          title: TextView(
            texto: 'Supermercados para comparar',
            fontWeight: FontWeight.bold,
            fontSize: UiUtils().screenWidth * 0.040,
          ),
        ),
        body: Container(
          child: Column(
            children: [
              const SizedBox(
                height: 25,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: authProvider.availableSupermarkets.length,
                  itemBuilder: (context, index) {
                    final isSelected = isSelectedMarket[index];
                    final isSupermarketSelected =
                        authProvider.finalSuperMarket.every(
                      (element) =>
                          element.name ==
                          authProvider.availableSupermarkets[index].name,
                    );

                    return buildCardMarket(
                      context,
                      authProvider.availableSupermarkets[index].imgs!,
                      authProvider.availableSupermarkets[index].name,
                      () {
                        setState(() {
                          isSelectedMarket[index] = !isSelectedMarket[index];
                        });
                      },
                      isSelected ? Colors.red : Colors.white,
                      isSupermarketSelected,
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: UiUtils().screenWidth * 0.34,
                height: 55,
                child: CustomFilledButton(
                  text: 'Continuar ',
                  buttonColor: Colors.red,
                  onPressed: () {
                    final selectedSupermarkets = <Market>[];

                    // Recorre los índices seleccionados y agrega los supermercados correspondientes
                    for (int i = 0; i < isSelectedMarket.length; i++) {
                      if (isSelectedMarket[i]) {
                        final selectedSupermarket =
                            authProvider.availableSupermarkets[i];
                        selectedSupermarkets.add(selectedSupermarket);
                      }
                    }

                    //  al menos 2 supermercados antes de continuar
                    if (selectedSupermarkets.length >= 2) {
                      authProvider.finalSuperMarket
                          .addAll(selectedSupermarkets);
                      authProvider
                          .setSupermarket(authProvider.selectedSupermarket);
                    } else {
                      //  mensaje de error si no ha seleccionado al menos 2 supermercados
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('Seleccione al menos dos supermercados.'),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCardMarket(
    BuildContext context,
    String image,
    String name,
    VoidCallback customTap,
    Color selectedColor,
    bool isSupermarketSelected,
  ) {
    final size = MediaQuery.of(context).size;

    return (!isSupermarketSelected)
        ? GestureDetector(
            onTap: customTap,
            child: Container(
              height: 200,
              width: size.width * 0.9,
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
          )
        : Stack(
            children: [
              Container(
                height: 200,
                width: size.width * 0.9,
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
                        color:
                            Colors.black, // Color del nombre del supermercado
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 25,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.green, // Puedes ajustar el color aquí
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Seleccionado',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          );
  }
}
