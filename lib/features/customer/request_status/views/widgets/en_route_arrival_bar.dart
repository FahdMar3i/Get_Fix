import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class EnRouteArrivalBar extends StatelessWidget {
  const EnRouteArrivalBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF9C3), // Light cream yellow
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "ESTIMATED ARRIVAL",
            style: AppTextStyles.title12Grey.copyWith(
              color: const Color(0xFF854D0E), // Burnt orange/brown
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                "8 mins",
                style: AppTextStyles.title24BlackBold.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "On time",
                style: AppTextStyles.title16BlackBold.copyWith(
                  color: const Color(0xFF166534), // Forest green
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
