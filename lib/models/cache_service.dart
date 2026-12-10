import 'dart:convert';

import 'package:finalapp/models/product_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CacheService {
  static const String boxName = "products_cache_box";
  static const String productsKey = "cached_products_json";

  static init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  Box<String> get box => Hive.box(boxName);

  Future<void> saveProducts(List<ProductModel> products) async {
    await box.put(productsKey, jsonEncode(products));
  }

  Future<List<ProductModel>> getProducts() async {
    final cachedProductsJson = box.get(productsKey);
    if (cachedProductsJson != null) {
      final List<ProductModel> cachedProducts = jsonDecode(cachedProductsJson);
      return cachedProducts;
    }
    return [];
  }
}
