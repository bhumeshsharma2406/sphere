import 'package:flutter/material.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../home/main_navigation.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  int currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Join Communities",
      "subtitle": "Connect with people who share your interests.",
    },

    {
      "title": "Collaborate Together",
      "subtitle": "Build projects, teams, and opportunities.",
    },

    {
      "title": "Discover Locally",
      "subtitle": "Find nearby creators, events, and communities.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),

          child: Column(
            children: [
              // Skip Button
              Align(
                alignment: Alignment.topRight,

                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,

                      MaterialPageRoute(builder: (_) => const MainNavigation()),
                    );
                  },

                  child: Text("Skip", style: AppTextStyles.bodyMedium),
                ),
              ),

              // PageView
              Expanded(
                child: PageView.builder(
                  controller: _controller,

                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },

                  itemCount: onboardingData.length,

                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        // Icon
                        Container(
                          height: 140,
                          width: 140,

                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),

                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.groups,
                            size: 70,
                            color: AppColors.primary,
                          ),
                        ),

                        const SizedBox(height: AppSizes.spacingLarge),

                        // Title
                        Text(
                          onboardingData[index]["title"]!,

                          style: AppTextStyles.headingMedium,

                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: AppSizes.spacingMedium),

                        // Subtitle
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),

                          child: Text(
                            onboardingData[index]["subtitle"]!,

                            style: AppTextStyles.bodyMedium,

                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: List.generate(onboardingData.length, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),

                    margin: const EdgeInsets.symmetric(horizontal: 4),

                    height: 8,

                    width: currentIndex == index ? 24 : 8,

                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? AppColors.primary
                          : AppColors.borderColor,

                      borderRadius: BorderRadius.circular(20),
                    ),
                  );
                }),
              ),

              const SizedBox(height: AppSizes.spacingLarge),

              // Next / Get Started Button
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: () {
                    if (currentIndex == onboardingData.length - 1) {
                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const MainNavigation(),
                        ),
                      );
                    } else {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 400),

                        curve: Curves.easeInOut,
                      );
                    }
                  },

                  child: Text(
                    currentIndex == onboardingData.length - 1
                        ? "Get Started"
                        : "Next",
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
