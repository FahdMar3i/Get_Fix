import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import '../widgets/customer_signup_form.dart';

class CustomerSignupScreenBody extends StatelessWidget {
  const CustomerSignupScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        children: [
          // Decorative background circles
          Positioned(
            top: -SizeConfig.height * 0.1,
            right: -SizeConfig.width * 0.2,
            child: FadeInDown(
              duration: const Duration(milliseconds: 1500),
              child: Container(
                width: SizeConfig.width * 0.6,
                height: SizeConfig.width * 0.6,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: SizeConfig.height * 0.03),
                // Brand Logo
                FadeInDown(
                  duration: const Duration(milliseconds: 800),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        AppImages.logo,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                FadeInLeft(
                  duration: const Duration(milliseconds: 800),
                  delay: const Duration(milliseconds: 200),
                  child: Text(
                    "Join GetFix",
                    style: AppTextStyles.title24BlackBold.copyWith(
                      fontSize: 32,
                      color: AppColors.navy,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                FadeInLeft(
                  duration: const Duration(milliseconds: 800),
                  delay: const Duration(milliseconds: 400),
                  child: Text(
                    "Fill in your details to get started with our expert repair services.",
                    style: AppTextStyles.title16Grey.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.04),
                FadeInUp(
                  duration: const Duration(milliseconds: 1000),
                  delay: const Duration(milliseconds: 600),
                  child: const CustomerSignupForm(),
                ),
                SizedBox(height: SizeConfig.height * 0.04),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
