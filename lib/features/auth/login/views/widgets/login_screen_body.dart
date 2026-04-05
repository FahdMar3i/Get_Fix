import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'login_form.dart';

class LoginScreenBody extends StatelessWidget {
  const LoginScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        children: [
          // Decorative background circles - Left Top
          Positioned(
            top: -SizeConfig.height * 0.1,
            left: -SizeConfig.width * 0.2,
            child: FadeInDown(
              duration: const Duration(milliseconds: 1500),
              child: Container(
                width: SizeConfig.width * 0.7,
                height: SizeConfig.width * 0.7,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.04),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          // Decorative background circles - Right Middle
          Positioned(
            top: SizeConfig.height * 0.4,
            right: -SizeConfig.width * 0.15,
            child: FadeInRight(
              duration: const Duration(milliseconds: 1500),
              child: Container(
                width: SizeConfig.width * 0.4,
                height: SizeConfig.width * 0.4,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.03),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
            child: Column(
              children: [
                SizedBox(height: SizeConfig.height * 0.05),
                // Premium Logo Animation
                BounceInDown(
                  duration: const Duration(milliseconds: 1200),
                  child: Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 30,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.asset(
                          AppImages.logo,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.04),
                FadeInLeft(
                  duration: const Duration(milliseconds: 800),
                  delay: const Duration(milliseconds: 200),
                  child: Text(
                    "Welcome Back",
                    style: AppTextStyles.title32TextPrimaryBold.copyWith(
                      color: AppColors.navy,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                FadeInLeft(
                  duration: const Duration(milliseconds: 800),
                  delay: const Duration(milliseconds: 400),
                  child: Text(
                    "Log in to your GetFix account to manage your repairs and services",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.title16TextSecondaryW400.copyWith(
                      color: AppColors.textSecondary.withOpacity(0.7),
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.05),
                // LoginForm already has internal staggered animations
                const LoginForm(),
                SizedBox(height: SizeConfig.height * 0.03),
                // Staggered Footer
                FadeInUp(
                  duration: const Duration(milliseconds: 800),
                  delay: const Duration(milliseconds: 900),
                  child: Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "OR",
                          style: AppTextStyles.title16TextSecondaryW400.copyWith(
                            fontSize: 14,
                            color: AppColors.textSecondary.withOpacity(0.5),
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                ),
                SizedBox(height: SizeConfig.height * 0.04),
                FadeInUp(
                  duration: const Duration(milliseconds: 800),
                  delay: const Duration(milliseconds: 1100),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: AppTextStyles.title16TextSecondaryW400,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RouteNames.selectRoleScreen);
                        },
                        child: Text(
                          "Sign Up",
                          style: AppTextStyles.title16TextSecondaryW400.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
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
