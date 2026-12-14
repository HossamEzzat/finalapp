import 'package:finalapp/controllers/shop_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopController>();
    return Scaffold(
      appBar: AppBar(title: Text("Shopping Cart (${shop.cart.length})")),
      body: shop.cart.isEmpty
          ? Center(child: Text("Your cart is empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: shop.cart.length,
                    itemBuilder: (context, index) {
                      final product = shop.cart[index];
                      return ListTile(
                        leading: Image.network(product.thumbnail),
                        title: Text(product.title),
                        subtitle: Text("\$${product.price.toStringAsFixed(2)}"),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Subtotal: \$${shop.subtotalPrice.toStringAsFixed(2)}",
                      ),
                      Text("Tax: \$${shop.tax.toStringAsFixed(2)}"),
                      Text("Total: \$${shop.total.toStringAsFixed(2)}"),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () async {
                          final success = await shop.placeOrder();
                          if (success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Order placed successfully!"),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Failed to place order.")),
                            );
                          }
                        },
                        child: Text("Place Order"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
