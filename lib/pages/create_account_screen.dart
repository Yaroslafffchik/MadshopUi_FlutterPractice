import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';
import 'package:madshop_ui_potapkin/widgets/form_field.dart';
import 'package:madshop_ui_potapkin/widgets/blue_button.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen>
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

    _rightOffset = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.15, 1.0, curve: Curves.easeOut),
    ));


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
                height: h * 0.25,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: SvgPicture.asset(
                    AppAssets.lightBubleCreateAccount,
                    width: w * 1.4,
                    height: h * 0.55,
                    fit: BoxFit.contain,
                    alignment: Alignment.topLeft,
                  ),
                ),
              ),
            ),
          ),

          // правый тёмный пузырёк
          Positioned(
            top: h * 0.12,
            right: 0,
            child: SlideTransition(
              position: _rightOffset,
              child: SizedBox(
                width: w * 1.2,
                height: h * 0.35,
                child: Align(
                  alignment: Alignment.topRight,
                  child: SvgPicture.asset(
                    AppAssets.darkBubleCreateAccount,
                    width: w * 1.2,
                    height: h * 0.25,
                    fit: BoxFit.contain,
                    alignment: Alignment.topRight,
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
                  const SizedBox(height: 122),
                  const Text(
                    "Create Account",
                    style: TextStyle(
                      height: 1,
                      fontSize: 50,
                      letterSpacing: -0.5,
                      fontFamily: 'Raleway',
                      color: AppColors.fontBlack,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 176),
                  AppFormField(height: 55, placeholder: "Email"),
                  const SizedBox(height: 8),
                  AppFormField(
                    height: 55,
                    placeholder: "Password",
                    showEyeIcon: true,
                  ),
                  const SizedBox(height: 8),
                  AppFormField(
                    height: 55,
                    placeholder: "Your number",
                    showFlagPicker: true,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 52),
                  BlueButton(text: "Done", routeName: '/login', height: 61),
                  const SizedBox(height: 117),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
