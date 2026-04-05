import 'package:get_fix/core/app_route/route_names.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';

class TechnicianCard extends StatelessWidget {
  final TechnicianModel technician;
  const TechnicianCard({super.key, required this.technician});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteNames.customerTechnicianProfileScreen,
          arguments: technician,
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'tech_avatar_${technician.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: technician.imageUrl.isNotEmpty
                        ? technician.imageUrl.startsWith('http')
                            ? Image.network(
                                technician.imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    _buildPlaceholder(),
                              )
                            : Image.asset(
                                technician.imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    _buildPlaceholder(),
                              )
                        : _buildPlaceholder(),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        technician.name,
                        style: AppTextStyles.title18Black.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        technician.specialty,
                        style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Color(0xFF94A3B8),
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "${technician.distance.toStringAsFixed(1)} km away",
                            style: AppTextStyles.title16Grey.copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF9C3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFFEAB308), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        technician.rating.toString(),
                        style: AppTextStyles.title16BlackBold.copyWith(
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 60,
      height: 60,
      color: const Color(0xFFE2E8F0),
      child: const Icon(Icons.person, color: Color(0xFF94A3B8), size: 30),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomElevatedButton(
            name: "Book Now",
            onPressed: () {
              Navigator.pushNamed(
                context,
                RouteNames.serviceRequestScreen,
                arguments: technician,
              );
            },
            height: 40,
            backgroundColor: AppColors.primary,
            textStyle: AppTextStyles.title16BlackBold.copyWith(fontSize: 14),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                RouteNames.customerTechnicianProfileScreen,
                arguments: technician,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              minimumSize: const Size(double.infinity, 40),
            ),
            child: Text(
              "View Profile",
              style: AppTextStyles.title16BlackBold.copyWith(
                fontSize: 14,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
