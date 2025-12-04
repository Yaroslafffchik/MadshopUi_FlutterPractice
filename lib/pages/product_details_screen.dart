import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/models/product.dart';
import 'package:madshop_ui_potapkin/models/app_store.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final _colors = const ['Pink', 'Black', 'White', 'Blue', 'Green'];
  final _sizes = const ['XS', 'S', 'M', 'L', 'XL', 'XXL'];

  String? _selectedColor;
  String? _selectedSize;

  void _updateIfInCart(Product product, AppStore store) {
    if (store.isInCart(product.id) && _selectedColor != null && _selectedSize != null) {
      store.setSelectedOptions(product.id, color: _selectedColor!, size: _selectedSize!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final store = AppStore.instance;

    final screenSize = MediaQuery.of(context).size;
    final imageHeight = screenSize.height * 0.5;
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final bottomPadding = bottomInset + 120.0;

    final nameStyle = const TextStyle(
      color: AppColors.fontBlack,
      fontSize: 22,
      fontFamily: 'Raleway',
      fontWeight: FontWeight.w600,
      letterSpacing: -0.22,
    );

    final sectionTitle = const TextStyle(
      color: AppColors.fontBlack,
      fontSize: 18,
      fontFamily: 'Raleway',
      fontWeight: FontWeight.w700,
    );

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 0, 20, bottomPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: imageHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(product.imagePath, fit: BoxFit.cover),
                  SafeArea(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Material(
                          color: Colors.white.withOpacity(0.85),
                          shape: const CircleBorder(),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: AppColors.fontBlack),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(product.name, softWrap: true, style: nameStyle),
            const SizedBox(height: 16),
            Text('Colors:', style: sectionTitle),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _colors.map((c) {
                final selected = _selectedColor == c;
                return _SelectPill(
                  label: c,
                  selected: selected,
                  onTap: () {
                    setState(() {
                      _selectedColor = c;
                    });
                    _updateIfInCart(product, store);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            Text('Sizes:', style: sectionTitle),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _sizes.map((s) {
                final selected = _selectedSize == s;
                return _SelectPill(
                  label: s,
                  selected: selected,
                  onTap: () {
                    setState(() {
                      _selectedSize = s;
                    });
                    _updateIfInCart(product, store);
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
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
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                if (_selectedColor == null || _selectedSize == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select color and size')),
                  );
                  return;
                }
                store.setSelectedOptions(product.id, color: _selectedColor!, size: _selectedSize!);
                if (!store.isInCart(product.id)) {
                  store.toggleCart(product.id);
                } else {
                  store.increaseQuantity(product.id);
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Added to cart')),
                );
                setState(() {});
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                backgroundColor: AppColors.buttonBlue,
              ),
              child: const Text(
                'Add to cart',
                style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'Nunito Sans',
                  color: AppColors.fontWhite,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SelectPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          minimumSize: const Size(48, 34),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          side: BorderSide(
            color: selected ? AppColors.buttonBlue : AppColors.fontBlack.withAlpha(80),
            width: 1.5,
          ),
          backgroundColor: selected ? AppColors.fieldLightBlue : Colors.white,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Nunito Sans',
            color: AppColors.fontBlack,
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
