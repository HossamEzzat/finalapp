import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finalapp/models/product_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AppFirebaseService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore store = FirebaseFirestore.instance;

  User? get user => auth.currentUser;

  Stream<User?> get authStateChange => auth.authStateChanges();

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final cred = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await cred.user?.updateDisplayName(name.trim());
    await store.collection("users").doc(cred.user?.uid).set({
      "name": name,
      "email": email,
      "createdAt": FieldValue.serverTimestamp(),
    });
    return cred;
  }

  Future<void> resetPassword(String email) async {
    await auth.sendPasswordResetEmail(email: email);
  }

  Future<void> signOut() async {
    await auth.signOut();
  }

  Future<void> toggleWishList(String uid, ProductModel product) async {
    final docRef = store
        .collection("users")
        .doc(uid)
        .collection("wishlist")
        .doc(product.id.toString());

    final snapShot = await docRef.get();
    if (snapShot.exists) {
      await docRef.delete();
    } else {
      await docRef.set(product.toJson());
    }
  }

  Future<void> createOrder(
    String uid,
    List<ProductModel> items,
    double totalPrice,
  ) async {
    await store.collection("users").doc(uid).collection("orders").add({
      "items": items.map((e) => e.toJson()).toList(),
      "total": totalPrice,
      "itemsCount": items.length,
      "status": "Confirmed",
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}
