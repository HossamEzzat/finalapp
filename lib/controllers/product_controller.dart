import 'package:finalapp/models/api_service.dart';
import 'package:finalapp/models/cache_service.dart';
import 'package:finalapp/models/firebase_service.dart';
import 'package:finalapp/models/product_model.dart';
import 'package:material_ui/material_ui.dart';

class ProductController extends ChangeNotifier {
  final ApiService apiService;
  final AppFirebaseService firebaseService;
  final CacheService cacheService;

  ProductController(this.apiService, this.firebaseService, this.cacheService);

  List<ProductModel> products = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchProducts({String? query}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final feteched = await apiService.getProducts(
        query: query,
      ); // يحتوي علي المنتجات القادمه من مصدرها: api
      products = feteched;
      if (query == null || query.isEmpty) {
        await cacheService.saveProducts(products);
      }
    } catch (e) {
      final cachedProducts = await cacheService.getProducts();
      if (cachedProducts.isNotEmpty) {
        products = cachedProducts;
        errorMessage = "عرض بيانات محفوظه موقتا (offline)";
      } else {
        errorMessage = "تعذر تحميل المنتجات ";
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
