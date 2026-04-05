import 'package:flutter/material.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'role_card.dart';

class SelectRoleScreenBody extends StatelessWidget {
  const SelectRoleScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
        child: Column(
          children: [
            SizedBox(height: SizeConfig.height * 0.04),
            Text(
              "Choose your account type:",
              textAlign: TextAlign.center,
              style: AppTextStyles.title32TextPrimaryBold,
            ),
            SizedBox(height: SizeConfig.height * 0.04),
            RoleCard(
              title: "Customer",
              description: "I want to find a professional technician to fix my electronics, appliances, or gadgets quickly.",
              imagePath: AppImages.customer,
              buttonText: "Select Customer",
              cardColor: AppColors.primary.withOpacity(0.15),
              onSelect: () {
                Navigator.pushNamed(context, RouteNames.customerSignUpScreen);
              },
            ),
            RoleCard(
              title: "Technician",
              description: "I am a professional repair expert looking to find jobs, manage my schedule, and grow my business.",
              imagePath: AppImages.technician,
              buttonText: "Select Technician",
              cardColor: AppColors.navy.withOpacity(0.1),
              onSelect: () {
                Navigator.pushNamed(context, RouteNames.technicianSignUpScreen);
              },
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: AppTextStyles.title16TextSecondaryW400,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, RouteNames.signInScreen);
                  },
                  child: Text(
                    "Log in",
                    style: AppTextStyles.title16TextSecondaryW400.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: SizeConfig.height * 0.05),
          ],
        ),
      ),
    );
  }
}
