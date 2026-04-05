import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/features/customer/profile/view_models/customer_profile_cubit/customer_profile_cubit.dart';
import 'package:get_fix/features/customer/profile/models/customer_profile_model.dart';
import 'profile_header.dart';
import 'profile_widgets.dart';

class CustomerProfileBody extends StatelessWidget {
  final CustomerProfileModel profile;

  const CustomerProfileBody({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // ── Header ──────────────────────────────────────────────────────
          ProfileHeader(profile: profile),
          const SizedBox(height: 16),

          // ── Stats bar (floating card) ────────────────────────────────────
          ProfileStatsBar(
            bookingsCount: profile.bookingsCount,
            reviewsCount: profile.reviewsCount,
          ),
          const SizedBox(height: 28),

          // ── Body content ────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Personal info section
                const ProfileSectionTitle(title: 'Personal Information', delay: 300),
                InfoCard(
                  icon: Icons.person_rounded,
                  title: 'FULL NAME',
                  value: profile.fullName,
                  index: 0,
                  iconColor: const Color(0xFF3B82F6),
                  iconBg: const Color(0xFFEFF6FF),
                ),
                InfoCard(
                  icon: Icons.email_rounded,
                  title: 'EMAIL',
                  value: profile.email,
                  index: 1,
                  iconColor: const Color(0xFF8B5CF6),
                  iconBg: const Color(0xFFF5F3FF),
                ),
                InfoCard(
                  icon: Icons.phone_android_rounded,
                  title: 'PHONE NUMBER',
                  value: profile.phone ?? 'Not provided',
                  index: 2,
                  iconColor: const Color(0xFF22C55E),
                  iconBg: const Color(0xFFF0FDF4),
                ),
                InfoCard(
                  icon: Icons.location_on_rounded,
                  title: 'PRIMARY CITY',
                  value: profile.city ?? 'Not specified',
                  index: 3,
                  iconColor: const Color(0xFFEF4444),
                  iconBg: const Color(0xFFFFF1F2),
                ),
                const SizedBox(height: 24),

                // Account & settings section
                const ProfileSectionTitle(title: 'Account & Settings', delay: 600),
                ActionTile(
                  icon: Icons.history_rounded,
                  title: 'My Bookings',
                  onTap: () => Navigator.pushNamed(
                    context,
                    RouteNames.customerBookingsScreen,
                  ),
                  index: 1,
                ),
                ActionTile(
                  icon: Icons.chat_bubble_rounded,
                  title: 'My Messages',
                  onTap: () {},
                  index: 2,
                  badge: 'NEW',
                ),
                ActionTile(
                  icon: Icons.notifications_rounded,
                  title: 'Notifications',
                  onTap: () {},
                  index: 3,
                ),
                ActionTile(
                  icon: Icons.security_rounded,
                  title: 'Privacy & Security',
                  onTap: () {},
                  index: 4,
                ),
                ActionTile(
                  icon: Icons.info_outline_rounded,
                  title: 'About GetFix',
                  onTap: () {},
                  index: 5,
                ),
                const SizedBox(height: 20),

                // Sign out
                FadeInUp(
                  delay: const Duration(milliseconds: 900),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _showLogoutDialog(context);
                      },
                      icon: const Icon(Icons.logout_rounded,
                          color: Colors.redAccent, size: 20),
                      label: Text(
                        'Sign Out',
                        style: AppTextStyles.title16BlackBold.copyWith(
                          color: Colors.redAccent,
                          fontSize: 15,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                            color: Color(0xFFFECACA), width: 1.5),
                        backgroundColor: const Color(0xFFFFF1F2),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                // Version info
                FadeInUp(
                  delay: const Duration(milliseconds: 1000),
                  child: Center(
                    child: Text(
                      'GetFix v1.0.0',
                      style: AppTextStyles.title16Grey.copyWith(
                        fontSize: 12,
                        color: const Color(0xFFCBD5E1),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.logout_rounded,
                  color: Colors.redAccent, size: 22),
            ),
            const SizedBox(width: 14),
            Text(
              'Sign Out',
              style: AppTextStyles.title18Black.copyWith(
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to sign out of your GetFix account?',
          style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.title16BlackBold.copyWith(
                color: const Color(0xFF64748B),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<CustomerProfileCubit>().logout().then((_) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteNames.signInScreen,
                  (route) => false,
                );
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            child: Text(
              'Sign Out',
              style: AppTextStyles.title16BlackBold.copyWith(
                  color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
