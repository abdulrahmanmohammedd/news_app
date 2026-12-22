import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/modules/layout/screens/layout_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contentColor = Theme.of(context).splashColor;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ZoomIn(
                duration: const Duration(seconds: 2),
                child: Center(
                  child: Image.asset(
                    'assets/images/news_logo.png',
                    color: contentColor,
                  ),
                ),
              ),
            ),
            FadeInUp(
              delay: const Duration(seconds: 2),
              onFinish: (direction) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LayoutScreen(),
                  ),
                );
              },
              child: Center(
                child: Text(
                  'Created by Abdelrahman Mohamed',
                  style: TextStyle(
                    color: contentColor.withValues(alpha: 0.7),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}