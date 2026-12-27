import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:tradingapp/app/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState(){
    super.initState();
    createDelay();
  }

  Future<void> createDelay() async{
    await Future.delayed(
      const Duration(seconds: 5),
    );

    if (!mounted) return;

    context.go(AppRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Lottie.asset(
            'assets/animations/trading_domain_infinite_rotation.json',
            fit: BoxFit.fitWidth,
            repeat: false,
          ),
        ),
        const LinearProgressIndicator(),
      ],
    );
  }
}
