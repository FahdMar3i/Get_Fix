import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';

class EnRouteJobDetailsSection extends StatelessWidget {
  final RequestDetailsModel details;

  const EnRouteJobDetailsSection({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "JOB DETAILS",
            style: AppTextStyles.title12Grey.copyWith(
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
              color: const Color(0xFF94A3B8),
            ),
          ),
          const SizedBox(height: 20),
          _JobDetailRow(
            icon: Icons.build_rounded,
            iconColor: const Color(0xFFFFD600),
            title: details.serviceName,
            subtitle: "${details.serviceCategory} • #GF-${details.requestId != null ? details.requestId!.substring(0, 4).toUpperCase() : "8821"}",
          ),
          const SizedBox(height: 24),
          _JobDetailRow(
            icon: Icons.location_on_rounded,
            iconColor: const Color(0xFFFFD600),
            title: "Home",
            subtitle: details.address ?? "452 Oak Lane, Apt 4B",
          ),
        ],
      ),
    );
  }
}

class _JobDetailRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _JobDetailRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      duration: const Duration(milliseconds: 600),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.title16BlackBold.copyWith(
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.title14Grey.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
