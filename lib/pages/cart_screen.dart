import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/models/app_store.dart';
import 'package:madshop_ui_potapkin/widgets/blue_button.dart';
import 'package:madshop_ui_potapkin/widgets/product_card.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:madshop_ui_potapkin/widgets/app_navigator_bar.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int _currentIndex = 2;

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

  double _parsePrice(String s) {
    final cleaned = s.replaceAll(RegExp(r'[^0-9,\.]'), '');
    final normalized = cleaned.replaceAll(',', '.');
    return double.tryParse(normalized) ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStore.instance;
    final cartProducts = store.products.where((p) => store.isInCart(p.id)).toList();
    final total = cartProducts.fold<double>(0.0, (sum, p) => sum + _parsePrice(p.price) * store.getQuantity(p.id));
    final totalStr = '\$${total.toStringAsFixed(2).replaceAll('.', ',')}';
    final itemCount = cartProducts.length;

    // учёт высоты нижней панели: делаем достаточный bottom padding чтобы избежать overflow
    final extraBottomForBar = 160.0;
    final bottomPadding = MediaQuery.of(context).padding.bottom + extraBottomForBar;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Row(
              children: [
                const Text(
                  'Cart',
                  style: TextStyle(
                    color: AppColors.fontBlack,
                    fontSize: 28,
                    fontFamily: 'Raleway',
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.28,
                  ),
                ),
                const SizedBox(width: 7),
                if (itemCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.fieldLightBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      itemCount.toString(),
                      style: const TextStyle(
                        fontFamily: 'Raleway',
                        color: AppColors.fontBlack,
                        fontSize: 12,
                        letterSpacing: -0.18,
                        fontWeight: FontWeight.w700,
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
        child: ListView.builder(
          padding: EdgeInsets.only(top: 20, bottom: bottomPadding),
          itemCount: cartProducts.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            final product = cartProducts[index];
            final qty = store.getQuantity(product.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ProductCard(
                key: ValueKey(product.id),
                product: product,
                isFavorite: store.isFavorite(product.id),
                isInCart: true,
                isCartView: true,
                quantity: qty,
                onIncrease: () => store.increaseQuantity(product.id),
                onDecrease: () => store.decreaseQuantity(product.id),
                onRemoveFromCart: () => store.removeFromCart(product.id),
                onToggleFavorite: () => store.toggleFavorite(product.id),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withAlpha(8),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(color: AppColors.fontBlack),
                        children: [
                          const TextSpan(
                            text: 'Total ',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                          TextSpan(
                            text: totalStr,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),
                  BlueButton(text: 'Checkout', routeName: '/')
                ],
              ),
            ),
            AppNavigatorBar(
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
          ],
        ),
      ),
    );
  }
}
