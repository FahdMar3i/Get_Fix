import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class EarningsSummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String subTitle;
  final bool isTrendPositive;
  final String trendText;
  final IconData? icon;

  const EarningsSummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.subTitle,
    this.isTrendPositive = true,
    this.trendText = "",
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.width * 0.43,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Text(
            value,
            style: AppTextStyles.title32TextPrimaryBold.copyWith(fontSize: 24),
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 14, color: isTrendPositive ? Colors.green : Colors.grey),
                const SizedBox(width: 4),
              ],
              Text(
                trendText.isEmpty ? subTitle : trendText,
                style: AppTextStyles.title16Grey.copyWith(
                  fontSize: 10,
                  color: trendText.isNotEmpty && isTrendPositive ? Colors.green : Colors.grey,
                  fontWeight: trendText.isNotEmpty ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
