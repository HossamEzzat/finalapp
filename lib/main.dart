import 'package:finalapp/controllers/auth_controller.dart';
import 'package:finalapp/controllers/product_controller.dart';
import 'package:finalapp/controllers/shop_controller.dart';
import 'package:finalapp/models/api_service.dart';
import 'package:finalapp/models/cache_service.dart';
import 'package:finalapp/models/firebase_service.dart';
import 'package:finalapp/views/auth/login_view.dart';
import 'package:finalapp/views/store/home_expoler_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CacheService.init;

  final apiService = ApiService();
  final firebaseservice = AppFirebaseService();
  final cachedService = CacheService();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController(firebaseservice)),
        ChangeNotifierProvider(create: (_) => ShopController(firebaseservice)),
        ChangeNotifierProvider(
          create: (_) =>
              ProductController(apiService, firebaseservice, cachedService)
                ..fetchProducts(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return const HomeExpolerView();
          } else {
            return const LoginView();
          }
        },
      ),
    );
  }
}
