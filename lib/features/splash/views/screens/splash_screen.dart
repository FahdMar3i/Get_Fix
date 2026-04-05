import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() {
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, RouteNames.onBoardingScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Decorative background circles - Top Right
          Positioned(
            top: -SizeConfig.height * 0.1,
            right: -SizeConfig.width * 0.2,
            child: FadeInDown(
              duration: const Duration(milliseconds: 1500),
              child: Container(
                width: SizeConfig.width * 0.8,
                height: SizeConfig.width * 0.8,
                decoration: BoxDecoration(
                  color: AppColors.navy.withOpacity(0.03),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          // Decorative background circles - Bottom Left
          Positioned(
            bottom: -SizeConfig.height * 0.05,
            left: -SizeConfig.width * 0.1,
            child: FadeInUp(
              duration: const Duration(milliseconds: 1500),
              child: Container(
                width: SizeConfig.width * 0.5,
                height: SizeConfig.width * 0.5,
                decoration: BoxDecoration(
                  color: AppColors.navy.withOpacity(0.02),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // High-Impact Animated Logo
                ElasticIn(
                  duration: const Duration(milliseconds: 1500),
                  child: Container(
                    width: SizeConfig.width * 0.4,
                    height: SizeConfig.width * 0.4,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.navy.withOpacity(0.1),
                          blurRadius: 40,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Image.asset(
                        AppImages.logo,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.06),
                // Staggered App Name
                FadeInUp(
                  duration: const Duration(milliseconds: 1000),
                  delay: const Duration(milliseconds: 500),
                  child: Text(
                    "GetFix",
                    style: AppTextStyles.title24BlackBold.copyWith(
                      fontSize: 48,
                      color: AppColors.navy,
                      letterSpacing: -1,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                // Staggered Tagline
                FadeInUp(
                  duration: const Duration(milliseconds: 1000),
                  delay: const Duration(milliseconds: 800),
                  child: Text(
                    "Trusted experts at your door",
                    style: AppTextStyles.title16Grey.copyWith(
                      fontSize: 18,
                      color: AppColors.navy.withOpacity(0.6),
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.08),
                // Animated Loading Indicator
                FadeIn(
                  duration: const Duration(milliseconds: 1000),
                  delay: const Duration(milliseconds: 1200),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                      (index) => Flash(
                        duration: const Duration(seconds: 2),
                        delay: Duration(milliseconds: index * 200),
                        infinite: true,
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(1 - (index * 0.3)),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Premium Footer
          Positioned(
            bottom: SizeConfig.height * 0.05,
            left: 0,
            right: 0,
            child: FadeInUp(
              duration: const Duration(milliseconds: 1000),
              delay: const Duration(milliseconds: 1500),
              child: Opacity(
                opacity: 0.5,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.verified_user_rounded,
                      color: AppColors.navy,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Secure & Professional Service",
                      style: AppTextStyles.title16Grey.copyWith(
                        fontSize: 14,
                        color: AppColors.navy,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
