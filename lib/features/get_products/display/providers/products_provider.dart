import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartbuy/features/auth/display/providers/auth_provider.dart';
import 'package:smartbuy/features/get_products/data/data_sorurces/remote_data_sources.dart';
import 'package:smartbuy/features/get_products/data/repositories/products_repository_impl.dart';
import 'package:smartbuy/features/get_products/domain/entities/optimal_product.dart';
import 'package:smartbuy/features/get_products/domain/entities/product.dart';
import 'package:smartbuy/features/get_products/domain/use_cases/get_all_products.dart';
import 'package:smartbuy/features/get_products/domain/use_cases/get_producs_by_sub_category.dart';
import 'package:smartbuy/features/get_products/domain/use_cases/get_products_by_category.dart';

class ProductsProvider with ChangeNotifier {
  Product? selectedProduct;
  List<Product> products = [];
  List<Product> productsByCategory = [];
  List<Product> productsBySubCategory = [];
  List<Product> productsByCategoryAndMarket = [];
  List<Product> productsBySubCategoryAndMarket = [];
  List<Product> productsBySupermarket = [];
  List<Product> selectedProducts = [];
  List<OptimalProduct> optimalProducts = [];
  int quantity = 1;
  double total = 0.0;
  double optimalTotal = 0.0;
  Map<Product, int> selectedQuantities = {};
  String _selectedSubCategory = '';
  String get selectedSubCategory => _selectedSubCategory;
  int totalProducts = 0;
  int loadedProducts = 0;

  void increaseQuantity(Product product) {
    product.quantity++;
    notifyListeners();
  }

  void decreaseQuantity(Product product) {
    if (product.quantity > 1) {
      product.quantity--;
      notifyListeners();
    }
  }

  void setSelectedQuantity(Product product) {
    selectedQuantities[product] = quantity;
    notifyListeners();
  }

  Future<void> changeSubCategoryAndLoadProducts(
      BuildContext context, String subCategory, int offset, int limit) async {
    if (_selectedSubCategory != subCategory) {
      _selectedSubCategory = subCategory;
      productsBySubCategoryAndMarket.clear();
      await loadProductsBySubCategory(context, subCategory, limit,
          offset); // Llama a la función que carga los productos

      notifyListeners();
    }
  }

  Future<void> getProductByPage(BuildContext context) async {
    try {
      AuthProvider authProvider =
          Provider.of<AuthProvider>(context, listen: false);
      ProductsRepositoryImpl repositoryImpl = ProductsRepositoryImpl(
          RemoteProductsDataSourcesImpl(authProvider.storedToken!));
      final productList = await GetProducts(repositoryImpl).call();
      products = productList;
    } catch (e) {
      log('algo salio mal, getAllProducts: $e');
    }
  }

  Future<void> loadProductsByCategory(
      BuildContext context, String categorySmartbuy) async {
    try {
      AuthProvider authProvider = context.read<AuthProvider>();
      ProductsRepositoryImpl repositoryImpl = ProductsRepositoryImpl(
          RemoteProductsDataSourcesImpl(authProvider.storedToken!));
      final productListCategorie = await GetProductsByCategory(repositoryImpl)
          .callProductsByCategorie(categorySmartbuy);

      productsByCategory = productListCategorie;
      notifyListeners();
    } catch (e) {
      log('algo salio mal, getByCategory $e');
    }
  }

  Future<void> loadProductsBySubCategory(
      BuildContext context, String subCategory, int offset, int limit) async {
    try {
      AuthProvider authProvider = context.read<AuthProvider>();
      ProductsRepositoryImpl repositoryImpl = ProductsRepositoryImpl(
          RemoteProductsDataSourcesImpl(authProvider.storedToken!));
      final productListBySubCategory =
          await GetProductsBySubCategory(repositoryImpl)
              .callProductsBySubCategorie(
                  subCategory, authProvider.currentSupermarket, limit, offset);
      productsBySubCategory = productListBySubCategory;
    } catch (e) {
      log('algo salio mal, getBySubCategory $e');
    }
  }

  Future<void> loadMoreProductsBySubCategory(
      BuildContext context, String subCategory, int offset, int limit) async {
    try {
      AuthProvider authProvider = context.read<AuthProvider>();
      ProductsRepositoryImpl repositoryImpl = ProductsRepositoryImpl(
          RemoteProductsDataSourcesImpl(authProvider.storedToken!));
      final productListBySubCategory =
          await GetProductsBySubCategory(repositoryImpl)
              .callProductsBySubCategorie(
                  subCategory, authProvider.currentSupermarket, limit, offset);

      for (var product in productListBySubCategory) {
        if (!productsBySubCategory.contains(product)) {
          productsBySubCategory.add(product);
        }
      }

      loadedProducts = productsBySubCategory.length;

      notifyListeners();
    } catch (e) {
      log('Algo salió mal al cargar más productos de la subcategoría: $e');
    }
  }

  void addProductsToMyList(Product product) {
    for (var i = 0; i < quantity; i++) {
      selectedProducts.add(product);
      notifyListeners();
    }

    saveSelectedProductsToSharedPreferences(selectedProducts);
    notifyListeners();
  }

  void removeProductsFromMyList(Product product) {
    selectedProducts.remove(product);
    saveSelectedProductsToSharedPreferences(selectedProducts);
    notifyListeners();
  }

  double getTotalSelectedProductsPrice(String market) {
    double total = 0;
    for (selectedProduct in selectedProducts) {
      (market == 'Jumbo')
          ? total += selectedProduct!.precioJumbo * selectedProduct!.quantity
          : (market == 'Lider')
              ? total +=
                  selectedProduct!.precioLider * selectedProduct!.quantity
              : total +=
                  selectedProduct!.precioTottus * selectedProduct!.quantity;
    }
    return total;
  }

  double getTotalSelectedProductsPriceForOtherSupermarket(String supermarket) {
    double total = 0.0;

    for (selectedProduct in selectedProducts) {
      if (supermarket == 'Jumbo' && selectedProduct!.scoreJumbo >= 65) {
        if (selectedProduct!.scoreLider >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          total += selectedProduct!.precioJumbo * selectedProduct!.quantity;
        }
      } else if (supermarket == 'Lider' && selectedProduct!.scoreLider >= 65) {
        if (selectedProduct!.scoreJumbo >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          total += selectedProduct!.precioLider * selectedProduct!.quantity;
        }
      } else if (supermarket == 'Tottus' &&
          selectedProduct!.scoreTottus >= 65) {
        if (selectedProduct!.scoreJumbo >= 65 ||
            selectedProduct!.scoreLider >= 65) {
          total += selectedProduct!.precioTottus * selectedProduct!.quantity;
        }
      }
    }
    return total;
  }

  String getNamesForProdustInCeckList(String superMarket) {
    List<String> namesList = [];

    for (selectedProduct in selectedProducts) {
      String productName = '';

      if (superMarket == 'Jumbo' && selectedProduct!.scoreJumbo >= 65) {
        if (selectedProduct!.nameJumbo.isNotEmpty) {
          productName =
              '- ${selectedProduct?.nameJumbo} x ${selectedProduct!.quantity}';
          namesList.add(productName);
        }
      } else if (superMarket == 'Lider' && selectedProduct!.scoreLider >= 65) {
        if (selectedProduct!.nameLider.isNotEmpty) {
          productName =
              '- ${selectedProduct?.nameLider} x ${selectedProduct!.quantity}';
          namesList.add(productName);
        }
      } else if (superMarket == 'Tottus' &&
          selectedProduct!.scoreTottus >= 65) {
        if (selectedProduct!.nameTottus.isNotEmpty) {
          productName =
              '- ${selectedProduct?.nameTottus} x ${selectedProduct!.quantity}';
          namesList.add(productName);
        }
      }
    }

    return namesList.join('\n');
  }

  String getLenghtForProdustInCeckList(String superMarket) {
    List<String> namesList = [];

    for (selectedProduct in selectedProducts) {
      String productName = '';

      if (superMarket == 'Jumbo' && selectedProduct!.scoreJumbo >= 65) {
        if (selectedProduct!.nameJumbo.isNotEmpty
            //  &&
            //         selectedProduct!.scoreLider >= 65 ||
            //     selectedProduct!.scoreTottus >= 65
            ) {
          productName = '- ${selectedProduct?.nameJumbo}';
          namesList.add(productName);
        }
      } else if (superMarket == 'Lider' && selectedProduct!.scoreLider >= 65) {
        if (selectedProduct!.nameLider.isNotEmpty
            // &&
            //         selectedProduct!.scoreJumbo >= 65 ||
            //     selectedProduct!.scoreTottus >= 65
            ) {
          productName = '- ${selectedProduct?.nameLider}';
          namesList.add(productName);
        }
      } else if (superMarket == 'Tottus' &&
          selectedProduct!.scoreTottus >= 65) {
        if (selectedProduct!.nameTottus.isNotEmpty
            // &&
            //         selectedProduct!.scoreLider >= 65 ||
            //     selectedProduct!.scoreJumbo >= 65
            ) {
          productName = '- ${selectedProduct?.nameTottus}';
          namesList.add(productName);
        }
      }
    }

    return namesList.length.toString();
  }

//nombres de productos para la lista por coincidencias
  String getNamesForProdustInCeckListMatch(String superMarket) {
    List<String> namesList = [];

    for (selectedProduct in selectedProducts) {
      String productName = '';

      bool isMatched = false;

      if (superMarket == 'Jumbo' &&
          selectedProduct!.nameJumbo.isNotEmpty &&
          selectedProduct!.scoreJumbo >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreLider >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          productName =
              '- ${selectedProduct?.nameJumbo} x ${selectedProduct!.quantity}';
          namesList.add(productName);
        }
      }

      if (superMarket == 'Lider' &&
          selectedProduct!.nameLider.isNotEmpty &&
          selectedProduct!.scoreLider >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreJumbo >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          productName =
              '- ${selectedProduct?.nameLider} x ${selectedProduct!.quantity}';
          namesList.add(productName);
        }
      }

      if (superMarket == 'Tottus' &&
          selectedProduct!.nameTottus.isNotEmpty &&
          selectedProduct!.scoreTottus >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreLider >= 65 ||
            selectedProduct!.scoreJumbo >= 65) {
          productName =
              '- ${selectedProduct?.nameTottus} x ${selectedProduct!.quantity}';
          namesList.add(productName);
        }
      }
    }

    return namesList.join('\n');
  }

  //tamaño de la lista por coincidencias
  String getLenghtForProdustInCeckListMatch(String superMarket) {
    List<String> namesList = [];

    for (selectedProduct in selectedProducts) {
      String productName = '';

      bool isMatched = false;

      if (superMarket == 'Jumbo' &&
          selectedProduct!.nameJumbo.isNotEmpty &&
          selectedProduct!.scoreJumbo >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreLider >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          productName = '- ${selectedProduct?.nameJumbo}';
          namesList.add(productName);
        }
      }

      if (superMarket == 'Lider' &&
          selectedProduct!.nameLider.isNotEmpty &&
          selectedProduct!.scoreLider >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreJumbo >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          productName = '- ${selectedProduct?.nameLider}';
          namesList.add(productName);
        }
      }

      if (superMarket == 'Tottus' &&
          selectedProduct!.nameTottus.isNotEmpty &&
          selectedProduct!.scoreTottus >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreLider >= 65 ||
            selectedProduct!.scoreJumbo >= 65) {
          productName = '- ${selectedProduct?.nameTottus}';
          namesList.add(productName);
        }
      }
    }

    return namesList.length.toString();
  }

  //precio de los productos en la lista de coincidencias
  double getPricesForProdustInCeckListMatch(String superMarket) {
    double total = 0.0;

    for (selectedProduct in selectedProducts) {
      bool isMatched = false;

      if (superMarket == 'Jumbo' &&
          selectedProduct!.nameJumbo.isNotEmpty &&
          selectedProduct!.scoreJumbo >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreLider >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          total += selectedProduct!.precioJumbo * selectedProduct!.quantity;
        }
      }

      if (superMarket == 'Lider' &&
          selectedProduct!.nameLider.isNotEmpty &&
          selectedProduct!.scoreLider >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreJumbo >= 65 ||
            selectedProduct!.scoreTottus >= 65) {
          total += selectedProduct!.precioLider * selectedProduct!.quantity;
        }
      }

      if (superMarket == 'Tottus' &&
          selectedProduct!.nameTottus.isNotEmpty &&
          selectedProduct!.scoreTottus >= 65) {
        isMatched = true;
        if (isMatched && selectedProduct!.scoreLider >= 65 ||
            selectedProduct!.scoreJumbo >= 65) {
          total += selectedProduct!.precioTottus * selectedProduct!.quantity;
        }
      }
    }

    return total;
  }

  List<OptimalProduct> productForOptimalCar() {
    List<OptimalProduct> cheapestProducts = [];

    for (selectedProduct in selectedProducts) {
      // if (selectedProduct!.scoreLider >= 65 ||
      //     selectedProduct!.scoreJumbo >= 65 ||
      //     selectedProduct!.scoreTottus >= 65) {
      List<OptimalProduct> productsToCompare = [];

      if (selectedProduct!.nameLider.isNotEmpty &&
          selectedProduct!.precioLider != null &&
          selectedProduct!.scoreLider >= 65) {
        productsToCompare.add(OptimalProduct(
            name: selectedProduct!.nameLider,
            img: selectedProduct!.image1,
            price: selectedProduct!.precioLider * selectedProduct!.quantity,
            market: 'Lider',
            quantity: selectedProduct!.quantity));
      }

      if (selectedProduct!.nameJumbo.isNotEmpty &&
          selectedProduct!.precioJumbo != null &&
          selectedProduct!.scoreJumbo >= 65) {
        productsToCompare.add(OptimalProduct(
            name: selectedProduct!.nameJumbo,
            img: selectedProduct!.image1,
            price: selectedProduct!.precioJumbo * selectedProduct!.quantity,
            market: 'Jumbo',
            quantity: selectedProduct!.quantity));
      }

      if (selectedProduct!.nameTottus.isNotEmpty &&
          selectedProduct!.precioTottus != null &&
          selectedProduct!.scoreTottus >= 65) {
        productsToCompare.add(OptimalProduct(
            name: selectedProduct!.nameTottus,
            img: selectedProduct!.image1,
            price: selectedProduct!.precioTottus * selectedProduct!.quantity,
            market: 'Tottus',
            quantity: selectedProduct!.quantity));
      }

      if (productsToCompare.isNotEmpty) {
        // Encuentra el producto más barato en la lista de productos a comparar
        OptimalProduct cheapestProduct =
            productsToCompare.reduce((a, b) => a.price < b.price ? a : b);
        cheapestProducts.add(cheapestProduct);
      }
      // }
    }

    optimalProducts = cheapestProducts;

    return optimalProducts;
  }

  double totalPriceForOptimalCar() {
    double total = 0.0;
    for (var product in optimalProducts) {
      total += product.price;
    }

    return total;
  }

  double totalPriceSaving(String supermarker) {
    double total =
        getTotalSelectedProductsPrice(supermarker) - totalPriceForOptimalCar();
    return total;
  }

  void updateProductsBySearch(Product selectedProduct) {
    productsByCategoryAndMarket = productsByCategoryAndMarket
        .where((product) => product != selectedProduct)
        .toList();
    productsByCategoryAndMarket.insert(0, selectedProduct);
    notifyListeners();
  }

//aqui guardo la lista
  Future<void> saveSelectedProductsToSharedPreferences(
      List<Product> selectedProducts) async {
    final prefs = await SharedPreferences.getInstance();
    final selectedProductsJson =
        selectedProducts.map((product) => product.toJson()).toList();
    final selectedProductsJsonString = json.encode(selectedProductsJson);
    prefs.setString('selectedProducts', selectedProductsJsonString);
  }

//aqui Cargo la lista
  void loadSelectedProductsFromSharedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final selectedProductsJsonString = prefs.getString('selectedProducts');
    if (selectedProductsJsonString != null) {
      final selectedProductsJson =
          json.decode(selectedProductsJsonString) as List<dynamic>;
      final loadedSelectedProducts =
          selectedProductsJson.map((json) => Product.fromJson(json)).toList();
      selectedProducts = loadedSelectedProducts;
      notifyListeners();
    }
  }

  void resetData() {
    selectedProducts.clear(); // Limpiar la lista de compras
    notifyListeners();
  }
}
