import 'dart:async';
import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/widgets/shop_icon.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';

class StartSplashScreen extends StatefulWidget {
  const StartSplashScreen({super.key});

  @override
  State<StartSplashScreen> createState() => _StartSplashScreenState();
}

class _StartSplashScreenState extends State<StartSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);

    _navTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/create');
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: ScaleTransition(
          scale: _scale,
          child: const ShopIcon(),
        ),
      ),
    );
  }
}