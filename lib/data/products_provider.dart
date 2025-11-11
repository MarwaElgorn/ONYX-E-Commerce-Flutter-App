import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductsProvider with ChangeNotifier {
  final dio = Dio();
  List products = [];
  List filteredProducts = [];
  List<String> categories = []; 
  String selectedCategory = "All"; 

  bool loading = true;
  Set<String> favorites = {};
  Map<String, int> cart = {};

  ProductsProvider() {
    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    _loadPrefs();
  }

 
  Future<void> fetchProducts() async {
    try {
      final res = await dio.get('https://ecommerce.routemisr.com/api/v1/products');
      products = res.data['data'];

   
      categories = [
        "All",
        ...{
          for (var p in products)
            (p['category']['name'] ?? '').toString().trim()
        }..removeWhere((e) => e.isEmpty)
      ];

      filteredProducts = products;
    } catch (e) {
      debugPrint('Fetch error: $e');
    } finally {
      loading = false;
      notifyListeners();
    }
  }


  void filterByCategory(String category) {
    selectedCategory = category;

    if (category == "All") {
      filteredProducts = products;
    } else {
      filteredProducts = products
          .where((p) =>
              (p['category']['name'] ?? '').toString().toLowerCase() ==
              category.toLowerCase())
          .toList();
    }
    notifyListeners();
  }

  // بحث
  void searchProducts(String query) {
    final baseList = selectedCategory == "All"
        ? products
        : products
            .where((p) =>
                (p['category']['name'] ?? '').toString().toLowerCase() ==
                selectedCategory.toLowerCase())
            .toList();

    if (query.isEmpty) {
      filteredProducts = baseList;
    } else {
      filteredProducts = baseList
          .where((p) =>
              p['title'].toString().toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }


  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    favorites = prefs.getStringList('favorites')?.toSet() ?? {};

    final cartMap = prefs.getStringList('cartMap') ?? [];
    for (var item in cartMap) {
      final parts = item.split(':');
      if (parts.length == 2) {
        cart[parts[0]] = int.tryParse(parts[1]) ?? 1;
      }
    }
    notifyListeners();
  }


  Future<void> _savePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('favorites', favorites.toList());
    prefs.setStringList(
      'cartMap',
      cart.entries.map((e) => '${e.key}:${e.value}').toList(),
    );
  }


  bool isFavorite(String id) => favorites.contains(id);

  void toggleFavorite(String id) {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    _savePrefs();
    notifyListeners();
  }


  void addToCart(String id) {
    cart[id] = (cart[id] ?? 0) + 1;
    _savePrefs();
    notifyListeners();
  }

  void increaseQuantity(String id) {
    if (cart.containsKey(id)) {
      cart[id] = cart[id]! + 1;
      _savePrefs();
      notifyListeners();
    }
  }

  void decreaseQuantity(String id) {
    if (!cart.containsKey(id)) return;
    if (cart[id]! > 1) {
      cart[id] = cart[id]! - 1;
    } else {
      cart.remove(id);
    }
    _savePrefs();
    notifyListeners();
  }

  void deleteFromCart(String id) {
    cart.remove(id);
    _savePrefs();
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    _savePrefs();
    notifyListeners();
  }

  int get cartCount {
    int total = 0;
    for (var quantity in cart.values) {
      total += quantity;
    }
    return total;
  }

  
  double get cartTotalPrice {
    double total = 0;
    for (var entry in cart.entries) {
      final product = products.cast<Map>().firstWhere(
        (p) => p['_id'] == entry.key,
        orElse: () => <String, dynamic>{},
      );
      if (product.containsKey('price')) {
        total += (product['price'] as num).toDouble() * entry.value;
      }
    }
    return total;
  }
}
