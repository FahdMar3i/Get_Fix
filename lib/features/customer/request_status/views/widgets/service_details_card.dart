import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';

class ServiceDetailsCard extends StatelessWidget {
  final RequestDetailsModel details;

  const ServiceDetailsCard({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "JOB DETAILS",
          style: AppTextStyles.title16Grey.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.0,
            color: const Color(0xFF94A3B8),
          ),
        ),
        const SizedBox(height: 24),
        _buildItem(
          icon: Icons.build_rounded,
          title: details.serviceName.isEmpty ? "Leaking Kitchen Faucet" : details.serviceName,
          subtitle: "${details.serviceCategory} • #GF-8821",
          iconColor: const Color(0xFFFFD700), // Yellow
        ),
        const SizedBox(height: 24),
        _buildItem(
          icon: Icons.location_on_rounded,
          title: "Home",
          subtitle: "452 Oak Lane, Apt 4B", // This could be dynamic later
          iconColor: const Color(0xFFFFD700), // Yellow
        ),
      ],
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 24),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.title16BlackBold.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: AppTextStyles.title14Grey.copyWith(
                  color: const Color(0xFF64748B),
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
