import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:animate_do/animate_do.dart';

class EstimatedArrivalCard extends StatelessWidget {
  final int minutes;
  final String status;

  const EstimatedArrivalCard({
    super.key,
    required this.minutes,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF6DE), // Light yellow background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "ESTIMATED ARRIVAL",
            style: AppTextStyles.title16Grey.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              ZoomIn(
                duration: const Duration(milliseconds: 700),
                child: Text(
                  "$minutes mins",
                  style: AppTextStyles.title20BlackBold.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (status == "On time")
                Pulse(
                  infinite: true,
                  duration: const Duration(milliseconds: 1500),
                  child: Text(
                    status,
                    style: AppTextStyles.title16BlackBold.copyWith(
                      color: const Color(0xFF0D9488), // Teal/Green color
                    ),
                  ),
                )
              else 
                Flash(
                  infinite: true,
                  duration: const Duration(milliseconds: 1500),
                  child: Text(
                    status,
                    style: AppTextStyles.title16BlackBold.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
