import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';
import 'package:madshop_ui_potapkin/widgets/form_field.dart';
import 'package:madshop_ui_potapkin/widgets/blue_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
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

    _rightOffset =
        Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animController,
            curve: const Interval(0.15, 1.0, curve: Curves.easeOut),
          ),
        );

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
                    AppAssets.lightBubleLoginLeft,
                    width: w * 1.4,
                    height: h * 0.55,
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
                    AppAssets.darkBubleLoginLeft,
                    width: w * 3,
                    height: h * 0.33,
                    fit: BoxFit.contain,
                    alignment: Alignment.topLeft,
                  ),
                ),
              ),
            ),
          ),

          // правый тёмный пузырёк
          Positioned(
            top: h * 0.22,
            right: 0,
            child: SlideTransition(
              position: _rightOffset,
              child: SizedBox(
                width: w * 1.2,
                height: h * 0.55,
                child: Align(
                  alignment: Alignment.topRight,
                  child: SvgPicture.asset(
                    AppAssets.darkBubleLoginRight,
                    width: w * 3,
                    height: h * 0.22,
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
                  const SizedBox(height: 438),

                  const Text(
                    "Login",
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 52,
                      fontWeight: FontWeight.w700,
                      color: AppColors.fontBlack,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "Good to see you back! 🖤 ",
                    style: TextStyle(
                      fontFamily: 'Nunito Sans',
                      fontSize: 19,
                      fontWeight: FontWeight.w300,
                      color: AppColors.fontBlack,
                    ),
                  ),

                  const SizedBox(height: 17),

                  AppFormField(
                      placeholder: "Email",
                      height: 65,
                  ),

                  const SizedBox(height: 37),
                  
                  BlueButton(
                      text: "LogIn",
                      routeName: "/password",
                      height: 61
                  ),

                  const SizedBox(height: 14),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/create');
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
                  )


                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
