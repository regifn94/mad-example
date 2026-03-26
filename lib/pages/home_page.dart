import 'package:flutter/material.dart';
import '../model/product.dart';
import '../widgets/search_bar.dart';
import '../widgets/menu_chip.dart';
import '../widgets/banner_slider.dart';
import '../widgets/section_title.dart';
import '../widgets/category_list.dart';
import '../widgets/product_card.dart';

final List<Product> products = List.generate(
  6,
  (index) => Product(
    name: "Product $index",
    brand: "Brand",
    image: "https://picsum.photos/300?random=$index",
    price: 10.99,
  ),
);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SearchBarWidget(),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    MenuChip(icon: Icons.favorite_border, text: "Favorites"),
                    MenuChip(icon: Icons.history, text: "History"),
                    MenuChip(icon: Icons.people_outline, text: "Following"),
                  ],
                ),

                const SizedBox(height: 16),

                const BannerSlider(),

                const SizedBox(height: 20),

                const SectionTitle(title: "Title"),
                const SizedBox(height: 12),

                const CategoryList(),

                const SizedBox(height: 20),

                const SectionTitle(title: "Title"),
                const SizedBox(height: 12),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 6,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    return ProductCard(product: products[index]);
                  },
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
