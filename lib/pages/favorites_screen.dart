import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/models/app_store.dart';
import 'package:madshop_ui_potapkin/widgets/product_card.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:madshop_ui_potapkin/widgets/app_navigator_bar.dart';
import 'dart:math' as math;

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    AppStore.instance.addListener(_onStoreChanged);
  }

  @override
  void dispose() {
    AppStore.instance.removeListener(_onStoreChanged);
    super.dispose();
  }

  void _onStoreChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final store = AppStore.instance;
    final favProducts = store.products.where((p) => store.isFavorite(p.id)).toList();

    final screenWidth = MediaQuery.of(context).size.width;
    final available = math.max(0.0, screenWidth - 40.0);
    final computedCols = (available / 180.0).floor();
    final crossAxisCount = computedCols.clamp(2, 8);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Row(
              children: const [
                Text(
                  'Favorites',
                  style: TextStyle(
                    color: AppColors.fontBlack,
                    fontSize: 28,
                    fontFamily: 'Raleway',
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.28,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: GridView.builder(
          padding: const EdgeInsets.only(top: 20, bottom: 20),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 5,
            mainAxisSpacing: 8,
            childAspectRatio: 0.65,
          ),
          itemCount: favProducts.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            final product = favProducts[index];
            return ProductCard(
              key: ValueKey(product.id),
              product: product,
              isFavorite: true,
              isInCart: store.isInCart(product.id),
              isFavoritesView: true,
              onToggleFavorite: () => store.toggleFavorite(product.id),
              onToggleCart: () => store.toggleCart(product.id),
            );
          },
        ),
      ),
      bottomNavigationBar: AppNavigatorBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
            if (index == 0) Navigator.pushReplacementNamed(context, '/shop');
            if (index == 1) Navigator.pushReplacementNamed(context, '/favorites');
            if (index == 2) Navigator.pushReplacementNamed(context, '/cart');
          });
        },
      ),
    );
  }
}
