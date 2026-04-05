import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';

class AboutSectionWidget extends StatelessWidget {
  final TechnicianModel technician;
  const AboutSectionWidget({super.key, required this.technician});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About ${technician.name.split(' ').first}",
          style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 12),
        Text(
          technician.about,
          style: AppTextStyles.title16Grey.copyWith(
            fontSize: 14,
            height: 1.6,
            color: const Color(0xFF475569),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: technician.tags.map((tag) => _buildTag(tag)).toList(),
        ),
      ],
    );
  }

  Widget _buildTag(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // Slate 100
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        title,
        style: AppTextStyles.title16BlackBold.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF1E293B),
        ),
      ),
    );
  }
}
