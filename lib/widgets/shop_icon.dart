import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ShopIcon extends StatelessWidget {
  const ShopIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final size = screenWidth * 0.6 > 330 ? 330.0 : screenWidth * 0.6;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(25),
            blurRadius: 8,
            spreadRadius: 0,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Center(
        child: SvgPicture.asset(
          AppAssets.splashScreen,
          width: size * 0.5,
          height: size * 0.5,
          fit: BoxFit.contain,
          semanticsLabel: 'Shop logo',
        ),
      ),
    );
  }
}