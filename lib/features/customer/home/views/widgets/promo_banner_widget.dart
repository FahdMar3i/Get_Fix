import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class PromoBannerWidget extends StatelessWidget {
  const PromoBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Fix it today!",
                style: AppTextStyles.title18Black.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.5,
                child: RichText(
                  text: TextSpan(
                    style: AppTextStyles.title16BlackBold.copyWith(
                        fontSize: 14, fontWeight: FontWeight.normal),
                    children: [
                      const TextSpan(text: "Get 20% off your first booking with code\n"),
                      TextSpan(
                        text: "FIX20",
                        style: AppTextStyles.title16BlackBold.copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: -10,
            bottom: -30,
            child: Opacity(
              opacity: 0.2,
              child: Icon(
                Icons.handyman,
                size: 120,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
