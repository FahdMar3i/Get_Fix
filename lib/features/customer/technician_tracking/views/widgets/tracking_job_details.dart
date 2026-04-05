import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:animate_do/animate_do.dart';

class TrackingJobDetails extends StatelessWidget {
  final String jobTitle;
  final String jobSubtitle;
  final String locationTitle;
  final String locationSubtitle;

  const TrackingJobDetails({
    super.key,
    required this.jobTitle,
    required this.jobSubtitle,
    required this.locationTitle,
    required this.locationSubtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "JOB DETAILS",
            style: AppTextStyles.title16Grey.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          _buildItem(
            icon: Icons.build_rounded, // wrench
            iconColor: AppColors.primary,
            title: jobTitle,
            subtitle: jobSubtitle,
          ),
          const SizedBox(height: 20),
          _buildItem(
            icon: Icons.location_on_rounded, // location marker
            iconColor: AppColors.primary,
            title: locationTitle,
            subtitle: locationSubtitle,
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return FadeInLeft(
      duration: const Duration(milliseconds: 600),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.title16BlackBold,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.title14Grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
