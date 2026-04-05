import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class JobListItem extends StatelessWidget {
  final String title;
  final String address;
  final String status;
  final String? time;
  final Color iconColor;
  final IconData icon;
  final bool isCompleted;
  final VoidCallback? onTap;

  const JobListItem({
    super.key,
    required this.title,
    required this.address,
    required this.status,
    this.time,
    required this.iconColor,
    required this.icon,
    this.isCompleted = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isCompleted ? Colors.white.withOpacity(0.5) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.title18Black.copyWith(
                        fontSize: 16,
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                        color: isCompleted ? Colors.grey : Colors.black,
                      ),
                    ),
                    Text(
                      address,
                      style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
              if (time != null || status.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (status.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: status == "IN PROGRESS" 
                              ? const Color(0xFF0F172A) 
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: status == "IN PROGRESS" ? Colors.white : Colors.green,
                          ),
                        ),
                      ),
                    if (time != null)
                      Text(
                        time!,
                        style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
                      ),
                  ],
                ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
