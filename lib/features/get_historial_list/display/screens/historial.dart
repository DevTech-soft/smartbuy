import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartbuy/core/utils/text.dart';
import 'package:smartbuy/core/utils/ui_utils.dart';
import 'package:smartbuy/features/get_historial_list/display/providers/list_provider.dart';

class HistorialScreen extends StatefulWidget {
  const HistorialScreen({
    super.key,
  });

  @override
  State<HistorialScreen> createState() => _HistorialScreenState();
}

class _HistorialScreenState extends State<HistorialScreen> {
  bool isScreenLoad = false;
  late ListProvider listProvider;
  @override
  void didChangeDependencies() async {
    if (!isScreenLoad) {
      isScreenLoad = true;
      listProvider = Provider.of<ListProvider>(context);
      await listProvider.getHistorial(context);
    }

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Center(
          child: TextView(
            texto: 'Historial',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // const Text(
            //   'Historial:',
            //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            // ),

            listProvider.lists != null
                ? Expanded(
                    child: ListView.builder(
                      itemCount: listProvider.lists!.length,
                      itemBuilder: (context, index) {
                        List<dynamic> productList =
                            listProvider.lists![index].productsList;
                        // final productNames = productList
                        //     .join('\n'); // Convierte la lista en una cadena
                        final totalPrice = listProvider.lists![index].price;
                        final market = listProvider.lists![index].marketName;

                        return buildCardHistorial(
                            productList, totalPrice.toString(), market);
                      },
                    ),
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }

  Widget buildCardHistorial(
      List<dynamic> products, String totalPrice, String market) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(market,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return TextView(
                maxLines: 2,
                texto: products[index],
                textStyle: const TextStyle(overflow: TextOverflow.ellipsis),
                fontSize: 12,
              );
            },
          ),
          const SizedBox(height: 30),
          TextView(
            texto: 'Precio Total: \$$totalPrice',
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
