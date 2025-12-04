import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:madshop_ui_potapkin/models/product.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';
import 'package:madshop_ui_potapkin/models/app_store.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final bool isInCart;
  final bool isFavoritesView;
  final bool isCartView;
  final int quantity;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onToggleCart;
  final VoidCallback? onRemoveFromCart;
  final VoidCallback? onIncrease;
  final VoidCallback? onDecrease;
  final TextStyle? textStyle;

  const ProductCard({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.isInCart = false,
    this.isFavoritesView = false,
    this.isCartView = false,
    this.onToggleFavorite,
    this.onToggleCart,
    this.onRemoveFromCart,
    this.onIncrease,
    this.onDecrease,
    this.quantity = 1,
    this.textStyle,
  });

  void _openDetails(BuildContext context) {
    Navigator.pushNamed(context, '/product', arguments: product);
  }

  @override
  Widget build(BuildContext context) {
    final cartBaseTextStyle = textStyle ??
        const TextStyle(
          fontFamily: 'Nunito Sans',
          color: AppColors.fontBlack,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        );

    if (isCartView) {
      final opts = AppStore.instance.getSelectedOptions(product.id);
      final attrsText = (opts != null) ? '${opts.color}, Size: ${opts.size}' : null;

      const double cardHeight = 140;
      const double imageWidth = 100;
      const double controlsClusterWidth = 112;

      return SizedBox(
        height: cardHeight,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: imageWidth,
              height: cardHeight - 20,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () => _openDetails(context),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.white, width: 5),
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: AssetImage(product.imagePath),
                            fit: BoxFit.contain,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.black.withAlpha(25),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      elevation: 2,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onRemoveFromCart,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: SvgPicture.asset(
                            AppAssets.trash,
                            width: 16,
                            height: 16,
                            colorFilter: const ColorFilter.mode(
                              AppColors.buttonRed,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: cardHeight - 16,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 4, controlsClusterWidth, 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () => _openDetails(context),
                              child: Text(
                                product.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: cartBaseTextStyle,
                              ),
                            ),
                            const SizedBox(height: 6),
                            if (attrsText != null)
                              Text(
                                attrsText,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: cartBaseTextStyle.copyWith(fontWeight: FontWeight.w700),
                              ),
                            const Spacer(),
                            Text(
                              product.price,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.fontBlack,
                                fontSize: 17,
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _QuantityButton(
                            icon: Icons.remove,
                            onTap: () {
                              if (quantity > 1) {
                                onDecrease?.call();
                              } else {
                                onRemoveFromCart?.call();
                              }
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              quantity.toString(),
                              style: cartBaseTextStyle,
                            ),
                          ),
                          _QuantityButton(icon: Icons.add, onTap: onIncrease),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      width: 165,
      height: 260,
      child: GestureDetector(
        onTap: () => _openDetails(context),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 5,
              left: 5,
              right: 5,
              child: GestureDetector(
                onTap: () => _openDetails(context),
                child: Container(
                  width: 155,
                  height: 171,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.white, width: 5),
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage(product.imagePath),
                      fit: BoxFit.contain,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withAlpha(25),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 12,
              child: IconButton(
                onPressed: onToggleFavorite,
                icon: SvgPicture.asset(
                  AppAssets.noSelectedStrokeHeart,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    isFavorite ? AppColors.buttonRed : AppColors.buttonWhite,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            if (!isFavoritesView)
              Positioned(
                left: 12,
                top: 132,
                child: IconButton(
                  onPressed: onToggleCart,
                  icon: SvgPicture.asset(
                    AppAssets.noSelectedShoppingBar,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isInCart ? AppColors.buttonBlue : AppColors.buttonWhite,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            Positioned(
              top: 180,
              left: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 40,
                    child: Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.fontBlack,
                        fontSize: 12,
                        fontFamily: 'Nunito Sans',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.price,
                    style: const TextStyle(
                      color: AppColors.fontBlack,
                      fontSize: 17,
                      fontFamily: 'Raleway',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.17,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _QuantityButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38,
      height: 38,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          shape: const CircleBorder(),
          side: const BorderSide(color: AppColors.buttonBlue, width: 2),
          padding: EdgeInsets.zero,
          backgroundColor: Colors.white,
        ),
        child: Icon(icon, size: 18, color: AppColors.buttonBlue),
      ),
    );
  }
}
