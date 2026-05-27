import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    navigateToOnboarding();
  }

  void navigateToOnboarding() {
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),

          child: Stack(
            children: [
              // Version Text
              Positioned(
                top: 0,
                right: 0,

                child: Text("v1.0.0", style: AppTextStyles.caption),
              ),

              // Center Content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    // Logo
                    Container(
                      height: 90,
                      width: 90,

                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.15),

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.public,
                        size: 45,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: AppSizes.spacingLarge),

                    // App Name
                    Text("Sphere", style: AppTextStyles.headingLarge),

                    const SizedBox(height: AppSizes.spacingSmall),

                    // Tagline
                    Text(
                      "Connect Beyond Scrolling",
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),

              // Bottom Loader
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,

                child: Column(
                  children: [
                    const CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),

                    const SizedBox(height: AppSizes.spacingMedium),

                    Text("Loading Sphere...", style: AppTextStyles.caption),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
