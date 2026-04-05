import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';

class EnRouteActionButtons extends StatelessWidget {
  final String technicianName;
  const EnRouteActionButtons({super.key, required this.technicianName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: BounceInUp(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 200),
              child: CustomElevatedButton(
                name: "Call $technicianName",
                hPadding: 12,
                icon: Icons.call_rounded,
                iconColor: Colors.black,
                backgroundColor: AppColors.primary,
                textStyle: AppTextStyles.title16BlackBold.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                onPressed: () {},
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: BounceInUp(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 300),
              child: CustomElevatedButton(
                name: "Message",
                hPadding: 12,
                icon: Icons.chat_bubble_rounded,
                iconColor: Colors.white,
                backgroundColor: AppColors.navy,
                textStyle: AppTextStyles.title16BlackBold.copyWith(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
