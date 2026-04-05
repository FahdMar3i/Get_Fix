import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class DescribeIssueSection extends StatelessWidget {
  final TextEditingController controller;
  const DescribeIssueSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Describe the issue",
              style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
            ),
            const Icon(Icons.info_outline_rounded, size: 16, color: Color(0xFF94A3B8)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFF1F5F9)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            maxLines: 5,
            style: AppTextStyles.title16Black.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: "What needs fixing? Be as specific as possible...",
              hintStyle: AppTextStyles.title16Grey.copyWith(
                color: const Color(0xFF94A3B8),
                fontSize: 14,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            ),
          ),
        ),
      ],
    );
  }
}
