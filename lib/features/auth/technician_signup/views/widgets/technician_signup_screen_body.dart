import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'technician_signup_form.dart';

class TechnicianSignupScreenBody extends StatelessWidget {
  const TechnicianSignupScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        children: [
          // Decorative background circle
          Positioned(
            top: -SizeConfig.height * 0.05,
            left: -SizeConfig.width * 0.1,
            child: FadeInDown(
              duration: const Duration(milliseconds: 1500),
              child: Container(
                width: SizeConfig.width * 0.5,
                height: SizeConfig.width * 0.5,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.04),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: SizeConfig.height * 0.04),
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
                FadeInDown(
                  duration: const Duration(milliseconds: 800),
                  child: Text(
                    "Create Your Professional Account",
                    style: AppTextStyles.title22TextPrimaryW600.copyWith(
                      fontSize: 24,
                      color: AppColors.navy,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                FadeInLeft(
                  duration: const Duration(milliseconds: 800),
                  delay: const Duration(milliseconds: 200),
                  child: Text(
                    "Join the GetFix network and start earning by providing quality services.",
                    style: AppTextStyles.title16TextSecondaryW400,
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.04),
                FadeInUp(
                  duration: const Duration(milliseconds: 1000),
                  delay: const Duration(milliseconds: 400),
                  child: const TechnicianSignupForm(),
                ),
                SizedBox(height: SizeConfig.height * 0.05),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
