import 'package:finalapp/models/firebase_service.dart';
import 'package:finalapp/models/product_model.dart';
import 'package:material_ui/material_ui.dart';

class ShopController extends ChangeNotifier {
  final AppFirebaseService firebaseService;

  ShopController(this.firebaseService);

  final List<ProductModel> cart = [];
  final List<ProductModel> wishlist = [];

  double get subtotalPrice => cart.fold(0, (s, i) => s + i.price);

  double get tax => subtotalPrice * 0.8;

  double get total => subtotalPrice + tax;

  void addToCart(ProductModel product) {
    cart.add(product);
    notifyListeners();
  }

  void removeFromCart(ProductModel product) {
    cart.remove(product);
    notifyListeners();
  }

  bool isWishlisted(int productId) {
    return wishlist.any((product) => product.id == productId);
  }

  loadWishlist() async {
    final uid = firebaseService.user?.uid;
    if (uid == null) return;
    final items = await firebaseService.store
        .collection("users")
        .doc(uid)
        .collection("wishlist")
        .get();
    wishlist
      ..clear()
      ..addAll(items.docs.map((e) => ProductModel.fromJson(e.data())).toList());
    notifyListeners();
  }

  Future<void> toggleWishList(ProductModel product) async {
    final uid = firebaseService.user?.uid;
    if (uid != null) {
      await firebaseService.toggleWishList(uid, product);
    }
    if (isWishlisted(product.id)) {
      wishlist.removeWhere((product) => product.id == product.id);
    } else {
      wishlist.add(product);
    }
    notifyListeners();
  }

  placeOrder() async {
    final uid = firebaseService.user?.uid;
    if (uid == null || cart.isEmpty) return false;
    await firebaseService.createOrder(uid, List.from(cart), total);
    cart.clear();
    notifyListeners();
    return true;
  }
}
