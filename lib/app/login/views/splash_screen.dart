import 'package:flutter/material.dart';
import 'package:tradingapp/helper_function_widgets/color_codes.dart';
import 'package:tradingapp/helper_function_widgets/text_style_custom.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Welcome to splash view',
        style: TextStyleCustom.headerLargeStyle.copyWith(
          color: ColorCodes.lossColor,
        ),
      ),
    );
  }
}
