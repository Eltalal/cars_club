import 'package:car_app/core/resources/AssetsManager.dart';
import 'package:car_app/core/resources/ColorManager.dart';
import 'package:car_app/core/resources/RoutesManager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Column(
        children: [
          Expanded(
              child: Center(
                      child: Image.asset(
                        AssetsManager.finalLogo,
                        width: 200,
                        height: 200,
                      ))
                  .animate(
                    onComplete: (controller) {
                      Navigator.pushReplacementNamed(
                          context, RoutesManager.login);
                    },
                  )
                  .slideX(duration: const Duration(seconds: 1))
                  .then()
                  .scale(
                      duration: const Duration(seconds: 2),
                      begin: const Offset(0.5, 0.5))),
        ],
      ),
    );
  }
}
