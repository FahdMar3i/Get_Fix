import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:animate_do/animate_do.dart';

class YourTechnicianCard extends StatelessWidget {
  final String avatar;
  final String name;
  final double rating;
  final String role;
  final VoidCallback onCallPressed;
  final VoidCallback onMessagePressed;
  final VoidCallback onViewProfilePressed;

  const YourTechnicianCard({
    super.key,
    required this.avatar,
    required this.name,
    required this.rating,
    required this.role,
    required this.onCallPressed,
    required this.onMessagePressed,
    required this.onViewProfilePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SlideInRight(
                  duration: const Duration(milliseconds: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "YOUR TECHNICIAN",
                        style: AppTextStyles.title16Black.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          color: Colors.amber[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        name,
                        style: AppTextStyles.title20BlackBold.copyWith(fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            "$rating • $role",
                            style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: onViewProfilePressed,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.person_outline, size: 16, color: Color(0xFF1E293B)),
                              const SizedBox(width: 6),
                              Text(
                                "View Profile",
                                style: AppTextStyles.title14Black.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ZoomIn(
                duration: const Duration(milliseconds: 700),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    avatar,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[200],
                      child: const Icon(Icons.person, color: Colors.grey, size: 40),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElasticIn(
                  duration: const Duration(milliseconds: 1000),
                  delay: const Duration(milliseconds: 300),
                  child: CustomElevatedButton(
                    name: "Call $name".split(" ").take(2).join(" "), // E.g., Call Alex
                    hPadding: 4,
                    icon: Icons.phone,
                    iconColor: Colors.black,
                    backgroundColor: AppColors.primary,
                    textStyle: AppTextStyles.title16BlackBold,
                    onPressed: onCallPressed,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElasticIn(
                  duration: const Duration(milliseconds: 1000),
                  delay: const Duration(milliseconds: 500),
                  child: CustomElevatedButton(
                    name: "Message",
                    hPadding: 4,
                    icon: Icons.chat_bubble,
                    iconColor: Colors.white,
                    backgroundColor: const Color(0xFF0B132B), // Very dark navy/black
                    textStyle: AppTextStyles.title16Black.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    onPressed: onMessagePressed,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
