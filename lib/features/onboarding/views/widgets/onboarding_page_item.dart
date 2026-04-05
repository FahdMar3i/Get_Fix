import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/onboarding/models/onboarding_model.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel model;
  const OnboardingPageItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.08),
        child: Column(
          children: [
            SizedBox(height: SizeConfig.height * 0.02),
            // Premium Animated Image Container
            FadeInDown(
              duration: const Duration(milliseconds: 1000),
              from: 50,
              child: Container(
                height: SizeConfig.height * 0.42,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navy.withOpacity(0.1),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ],
                  image: DecorationImage(
                    image: AssetImage(model.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: SizeConfig.height * 0.05),
            // Staggered Title Animation
            FadeInLeft(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 200),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: model.title,
                      style: AppTextStyles.title30TextPrimaryBold.copyWith(
                        color: AppColors.navy,
                        fontSize: 28,
                        letterSpacing: -0.5,
                      ),
                    ),
                    if (model.highlightText != null) ...[
                      const TextSpan(text: " "),
                      TextSpan(
                        text: model.highlightText,
                        style: AppTextStyles.title30TextPrimaryBold.copyWith(
                          color: AppColors.primary,
                          fontSize: 28,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            // Staggered Subtitle Animation
            FadeInUp(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 400),
              child: Text(
                model.subtitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.title16TextSecondaryW400.copyWith(
                  color: AppColors.textSecondary.withOpacity(0.8),
                  height: 1.6,
                ),
              ),
            ),
            SizedBox(height: SizeConfig.height * 0.04),
          ],
        ),
      ),
    );
  }
}
