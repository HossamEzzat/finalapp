import 'package:finalapp/models/firebase_service.dart';
import 'package:material_ui/material_ui.dart';

class AuthController extends ChangeNotifier {
  final AppFirebaseService firebaseService;

  AuthController(this.firebaseService);

  bool isLoading = false;
  String? errorMessage;

  Future<bool> login({required String email, required String password}) {
    return runAuth(
      () => firebaseService.signIn(email: email, password: password),
    );
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) {
    return runAuth(
      () =>
          firebaseService.signUp(name: name, email: email, password: password),
    );
  }

  Future<bool> resetPassword(String email) {
    return runAuth(() => firebaseService.resetPassword(email));
  }

  Future<bool> signOut() {
    return runAuth(() => firebaseService.signOut());
  }

  Future<bool> runAuth(Future<void> Function() action) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      await action();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
