import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';

class AppNavigatorBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppNavigatorBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.black,
        unselectedItemColor: AppColors.buttonBlue,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppAssets.noSelectedHome,
              colorFilter: ColorFilter.mode(
                currentIndex == 0 ? AppColors.black : AppColors.buttonBlue,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppAssets.noSelectedStrokeHeart,
              colorFilter: ColorFilter.mode(
                currentIndex == 1 ? AppColors.black : AppColors.buttonBlue,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppAssets.noSelectedShoppingBar,
              colorFilter: ColorFilter.mode(
                currentIndex == 2 ? AppColors.black : AppColors.buttonBlue,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
