import 'package:finalapp/controllers/product_controller.dart';
import 'package:finalapp/controllers/shop_controller.dart';
import 'package:finalapp/views/store/cart_view.dart';
import 'package:finalapp/views/store/product_details_view.dart';
import 'package:finalapp/views/store/wishlist_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeExpolerView extends StatefulWidget {
  const HomeExpolerView({super.key});

  @override
  State<HomeExpolerView> createState() => _HomeExpolerViewState();
}

class _HomeExpolerViewState extends State<HomeExpolerView> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final shopCtrl = context.watch<ShopController>();
    List<Widget> pages = [
      ProductsTab(title: "Home"),
      ProductsTab(title: "Explore"),
      WishlistView(),
      CartView(),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (int index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Hossam"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
        ],
      ),
    );
  }
}

class ProductsTab extends StatelessWidget {
  final String title;

  const ProductsTab({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final productCtrl = context.watch<ProductController>();
    final shopCtrl = context.watch<ShopController>();
    return Scaffold(
      appBar: AppBar(title: Text("ShopLite - $title")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search products",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onSubmitted: ((value) => context
                  .read<ProductController>()
                  .fetchProducts(query: value)),
            ),
          ),
          if (productCtrl.errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                productCtrl.errorMessage!,
                style: TextStyle(color: Colors.red),
              ),
            ),
          Expanded(
            child: productCtrl.isLoading
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 16.0,
                      mainAxisSpacing: 16.0,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      final product = productCtrl.products[index];
                      final isWishlisted = shopCtrl.isWishlisted(product.id);
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailsView(product: product),
                            ),
                          );
                        },
                        child: Card(
                          child: Column(
                            children: [
                              Image.network(product.thumbnail),
                              Text(product.title),
                              Text("\$${product.price.toStringAsFixed(2)}"),
                            ],
                          ),
                        ),
                      );
                    },
                    itemCount: productCtrl.products.length,
                  ),
          ),
        ],
      ),
    );
  }
}
