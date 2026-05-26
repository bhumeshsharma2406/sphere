import 'package:flutter/material.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 40),

              // Heading
              Text("Welcome to Sphere", style: AppTextStyles.headingLarge),

              const SizedBox(height: AppSizes.spacingSmall),

              const SizedBox(height: 4),

              // Subtitle
              SizedBox(
                width: 500,
                child: Text(
                  "A community based social networking app.",
                  style: AppTextStyles.bodyMedium,
                ),
              ),

              const SizedBox(height: 32),

              // TextField
              const TextField(
                decoration: InputDecoration(hintText: "Enter your email"),
              ),

              const SizedBox(height: AppSizes.spacingMedium),

              // Button
              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: () {},

                  child: Text("Continue", style: AppTextStyles.buttonText),
                ),
              ),

              const SizedBox(height: AppSizes.spacingLarge),

              // Card
              SizedBox(
                width: double.infinity,

                child: Card(
                  elevation: 0,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusMedium),

                    side: BorderSide(
                      color: AppColors.borderColor.withOpacity(0.2),
                    ),
                  ),

                  color: AppColors.cardColor,

                  child: Padding(
                    padding: const EdgeInsets.all(20),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Community Card",
                          style: AppTextStyles.headingSmall,
                        ),

                        const SizedBox(height: AppSizes.spacingSmall),

                        Text(
                          "This is how cards will look inside Sphere.",
                          style: AppTextStyles.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
