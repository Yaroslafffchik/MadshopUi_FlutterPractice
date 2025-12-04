import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/models/app_store.dart';
import 'package:madshop_ui_potapkin/widgets/app_navigator_bar.dart';
import 'package:madshop_ui_potapkin/widgets/form_field.dart';
import 'package:madshop_ui_potapkin/widgets/product_card.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'dart:math' as math;

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _currentIndex = 0;
  String _search = '';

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
    final products = store.products
        .where((p) => p.name.toLowerCase().contains(_search.toLowerCase()))
        .toList();

    // вычисляем количество колонок: ширина экрана минус горизонтальные паддинги (20 + 20)
    final screenWidth = MediaQuery.of(context).size.width;
    final available = math.max(0.0, screenWidth - 40.0);
    // целевая минимальная ширина плитки ~180px, но не меньше 2 колонок
    final computedCols = (available / 180.0).floor();
    final crossAxisCount = computedCols.clamp(2, 8);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                const Text(
                  'Shop',
                  style: TextStyle(
                    color: AppColors.fontBlack,
                    fontSize: 28,
                    fontFamily: 'Raleway',
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.28,
                  ),
                ),
                const SizedBox(width: 19),
                Expanded(
                  child: AppFormField(
                    placeholder: 'Search',
                    backgroundColor: AppColors.fieldLightBlue,
                    height: 46,
                    onChanged: (v) => setState(() => _search = v),
                    hintStyle: const TextStyle(
                      color: AppColors.fontBlue,
                      fontSize: 16,
                      fontFamily: 'Raleway',
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.16,
                    ),
                    inputTextStyle: const TextStyle(
                      color: AppColors.fontBlue,
                      fontSize: 16,
                      fontFamily: 'Raleway',
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.16,
                    ),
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
          itemCount: products.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              key: ValueKey(product.id),
              product: product,
              isFavorite: store.isFavorite(product.id),
              isInCart: store.isInCart(product.id),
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
            if (index == 0) {
              Navigator.pushReplacementNamed(context, '/shop');
            } else if (index == 1) {
              Navigator.pushReplacementNamed(context, '/favorites');
            } else if (index == 2) {
              Navigator.pushReplacementNamed(context, '/cart');
            }
          });
        },
      ),
    );
  }
}

