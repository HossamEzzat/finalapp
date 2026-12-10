import 'package:dio/dio.dart';
import 'package:finalapp/models/product_model.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      connectTimeout: Duration(milliseconds: 3000),
      receiveTimeout: Duration(milliseconds: 3000),
    ),
  );

  Future<List<ProductModel>> getProducts({String? query}) async {
    final endpoint = (query != null && query.isNotEmpty)
        ? "/products/search?q=$query"
        : "/products";

    final response = await dio.get(endpoint);
    final List<dynamic> productList =
        response.data["products"] ??
        []; // شيله ليست ب منتجات كلها علي شكل ماب لكل منتج
    return productList
        .map((product) => ProductModel.fromJson(product))
        .toList(); // convert list of product model
  }
}
