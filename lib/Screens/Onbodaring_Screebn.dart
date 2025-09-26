import 'package:flutter/material.dart';
import 'Model/onboarding_model.dart';
import 'Widget/Colors.dart';
import 'package:get/get.dart';

import 'location_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppsColor.secondary,
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: onboardingData.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final item = onboardingData[index];
                return Column(
                  children: [
                    // ==== Top Image with Rounded Bottom ====
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      child: SizedBox(
                        height: size.height * 0.55,
                        width: double.infinity,
                        child: Image.asset(
                          item.image,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // ==== Bottom Section (auto fill with color) ====
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        color: AppsColor.secondary, // same background color
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: AppsColor.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item.description,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppsColor.textSecondary,
                                height: 1.5,
                              ),
                            ),
                            const Spacer(),

                            // Dots Indicator
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                onboardingData.length,
                                    (dotIndex) =>
                                    _buildDot(dotIndex == _currentIndex),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Next Button
                            // Next / Get Started Button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppsColor.buttonPrimary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: () {
                                  if (_currentIndex == onboardingData.length - 1) {
                                    Get.off(() => const LocationScreen()); // ✅ Get Started → Location
                                  } else {
                                    _pageController.nextPage(
                                      duration: const Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                },
                                child: Text(
                                  _currentIndex == onboardingData.length - 1
                                      ? "Get Started"
                                      : "Next",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppsColor.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            // Skip Button
            Positioned(
              top: 16,
              right: 16,
              child: TextButton(
                onPressed: () {
                  Get.off(() => const LocationScreen());
                },
                child: const Text(
                  "Skip",
                  style: TextStyle(
                    color: AppsColor.textPrimary,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 20 : 8,
      decoration: BoxDecoration(
        color: isActive ? AppsColor.activeDot : AppsColor.inactiveDot,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
