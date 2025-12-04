import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';
import 'package:madshop_ui_potapkin/widgets/form_field.dart';
import 'package:madshop_ui_potapkin/widgets/blue_button.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<Offset> _leftOffset;
  late final Animation<Offset> _rightOffset;

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _leftOffset = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));


    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _animController.forward();
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // левый светлый пузырёк
          Positioned(
            top: 0,
            left: 0,
            child: SlideTransition(
              position: _leftOffset,
              child: SizedBox(
                width: w * 1.4,
                height: h * 0.40,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: SvgPicture.asset(
                    AppAssets.lightBublePassword,
                    width: w * 1.4,
                    height: h * 0.45,
                    fit: BoxFit.contain,
                    alignment: Alignment.topLeft,
                  ),
                ),
              ),
            ),
          ),
          //левый темный пузырёк
          Positioned(
            top: 0,
            left: 0,
            child: SlideTransition(
              position: _leftOffset,
              child: SizedBox(
                width: w * 1.2,
                height: h * 0.45,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: SvgPicture.asset(
                    AppAssets.darkBublePassword,
                    width: w * 3,
                    height: h * 0.33,
                    fit: BoxFit.contain,
                    alignment: Alignment.topLeft,
                  ),
                ),
              ),
            ),
          ),

          // контент поверх фоновых SVG
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 282),

                  const Center(
                    child: const Text(
                      "Hello!",
                      style: TextStyle(
                        fontFamily: 'Raleway',
                        fontSize: 28,
                        letterSpacing: -0.28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.fontBlack,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Center(
                    child: const Text(
                      "Type your password",
                      style: TextStyle(
                        fontFamily: 'Nunito Sans',
                        fontSize: 19,
                        fontWeight: FontWeight.w300,
                        color: AppColors.fontBlack,
                      ),
                    ),
                  ),

                  const SizedBox(height: 126),

                  AppFormField(
                    placeholder: 'Password',
                    height: 65,
                    showEyeIcon: true,
                  ),

                  const SizedBox(height: 83),

                  BlueButton(text: 'Start', routeName: '/shop', height: 61),

                  const SizedBox(height: 14),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        fontFamily: 'Nunito Sans',
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                        color: AppColors.fontBlack,
                      ),
                    ),
                  ),

                  const SizedBox(height: 67)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
