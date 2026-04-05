import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/profile/models/customer_profile_model.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:intl/intl.dart';

class ProfileHeader extends StatelessWidget {
  final CustomerProfileModel profile;

  const ProfileHeader({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return FadeInDown(
      duration: const Duration(milliseconds: 600),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Dark gradient banner
          Container(
            height: SizeConfig.height * 0.35,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36),
              ),
            ),
            child: Stack(
              children: [
                // Subtle circles decoration
                Positioned(
                  right: -30,
                  top: -30,
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.08),
                    ),
                  ),
                ),
                Positioned(
                  left: -20,
                  bottom: 20,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.06),
                    ),
                  ),
                ),
                // User Details
                Positioned(
                  bottom: SizeConfig.height * 0.04,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Text(
                        profile.fullName,
                        style: AppTextStyles.title20BlackBold.copyWith(
                          color: Colors.white,
                          fontSize: 22,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile.email,
                        style: AppTextStyles.title16Grey.copyWith(
                          color: Colors.white60,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (profile.createdAt != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.primary.withOpacity(0.4)),
                          ),
                          child: Text(
                            'Member since ${DateFormat('MMM yyyy').format(profile.createdAt!)}',
                            style: AppTextStyles.title16Grey.copyWith(
                              color: AppColors.primary,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Avatar floating above the banner
          Positioned(
            top: SizeConfig.height * 0.07,
            left: 0,
            right: 0,
            child: ZoomIn(
              delay: const Duration(milliseconds: 300),
              child: Center(
                child: Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        backgroundColor: const Color(0xFF1E293B),
                        backgroundImage:
                            profile.imageUrl != null && profile.imageUrl!.isNotEmpty
                                ? NetworkImage(profile.imageUrl!)
                                : null,
                        child: profile.imageUrl == null || profile.imageUrl!.isEmpty
                            ? const Icon(Icons.person_rounded,
                                size: 46, color: Color(0xFF94A3B8))
                            : null,
                      ),
                    ),
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.camera_alt_rounded,
                            color: Colors.black, size: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
