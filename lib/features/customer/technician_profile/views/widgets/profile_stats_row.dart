import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';

class ProfileStatsRow extends StatelessWidget {
  final TechnicianModel technician;
  const ProfileStatsRow({super.key, required this.technician});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            value: technician.rating.toString(),
            label: "RATING",
            icon: Icons.star,
            iconColor: const Color(0xFFFBBF24), // Yellow Star
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            value: technician.jobsDone.toString(),
            label: "JOBS DONE",
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            value: technician.responseTime,
            label: "RESPONSE",
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
    IconData? icon,
    Color? iconColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.height * 0.02,
        horizontal: 4,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            offset: const Offset(0, 4),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: AppTextStyles.title24BlackBold.copyWith(
                  fontSize: 20,
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 4),
                Icon(icon, color: iconColor, size: 16),
              ]
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.title16Grey.copyWith(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}
