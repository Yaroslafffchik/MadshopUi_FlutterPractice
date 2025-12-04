import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';

class BlueButton extends StatelessWidget {
  final String text;
  final String routeName;
  final double? width;
  final double? height;

  const BlueButton({
    super.key,
    required this.text,
    required this.routeName,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).pushReplacementNamed(routeName);
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: AppColors.buttonBlue,
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 22,
            fontFamily: 'Nunito Sans',
            color: AppColors.fontWhite,
            fontWeight: FontWeight.w300,
          ),
        ),
      ),
    );
  }
}
