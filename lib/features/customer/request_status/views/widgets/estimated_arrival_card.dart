import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:animate_do/animate_do.dart';

class EstimatedArrivalCard extends StatelessWidget {
  final int minutes;
  final String status;

  const EstimatedArrivalCard({
    super.key,
    this.minutes = 8,
    this.status = "On time",
  });

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      duration: const Duration(milliseconds: 600),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: const Color(0xFFFEF9C3), // Faded yellow from image
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ESTIMATED ARRIVAL",
              style: AppTextStyles.title16Grey.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
                color: const Color(0xFF71717A),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  "$minutes mins",
                  style: AppTextStyles.title20BlackBold.copyWith(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  status,
                  style: AppTextStyles.title16BlackBold.copyWith(
                    color: const Color(0xFF16A34A), // Success green
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
