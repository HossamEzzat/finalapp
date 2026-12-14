import 'package:finalapp/controllers/shop_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopController>();

    return Scaffold(
      appBar: AppBar(title: Text("your Wishlist (${shop.wishlist.length})")),
      body: shop.wishlist.isEmpty
          ? Center(child: Text("Your wishlist is empty"))
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: shop.wishlist.length,
              itemBuilder: (context, index) {
                final product = shop.wishlist[index];
                return ListTile(
                  leading: Image.network(product.thumbnail),
                  title: Text(product.title),
                  subtitle: Text("\$${product.price.toStringAsFixed(2)}"),
                );
              },
            ),
    );
  }
}
