import 'package:flutter/material.dart';

import '../../../../core/config/router/navigation_services.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      // drawer: const Icon(Icons.arrow_back_ios_new_outlined),
      appBar: AppBar(
        leading: backButton(context, Colors.black),
        title: const Text('Products'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded))
        ],
      ),
      body: const ProductViewWidget(),
      // floatingActionButton: FloatingActionButton.extended(
      //   label: const Text('Nuevo producto'),
      //   icon: const Icon( Icons.add ),
      //   onPressed: () {},
      // ),
    );
  }

  Widget backButton(BuildContext context, Color color) {
    return IconButton(
        onPressed: () {
          NavigateBy.pop(context);
        },
        icon: Icon(
          Icons.arrow_back,
          color: color,
          size: 28.0,
        ));
  }
}

class ProductViewWidget extends StatefulWidget {
  const ProductViewWidget({super.key});

  @override
  State<ProductViewWidget> createState() => _ProductViewWidgetState();
}

class _ProductViewWidgetState extends State<ProductViewWidget> {
  final ScrollController scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
