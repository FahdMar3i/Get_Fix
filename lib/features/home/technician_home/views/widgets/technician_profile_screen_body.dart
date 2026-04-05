import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_profile_cubit/technician_profile_cubit.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_profile_cubit/technician_profile_state.dart';
import 'package:get_fix/features/home/technician_home/models/technician_profile_model.dart';
import 'package:get_fix/core/app_route/route_names.dart';

class TechnicianProfileScreenBody extends StatelessWidget {
  const TechnicianProfileScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianProfileCubit, TechnicianProfileState>(
      builder: (context, state) {
        if (state is TechnicianProfileLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (state is TechnicianProfileError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.message),
                ElevatedButton(
                  onPressed: () => context
                      .read<TechnicianProfileCubit>()
                      .fetchTechnicianProfile(),
                  child: const Text("Retry"),
                ),
              ],
            ),
          );
        }

        if (state is TechnicianProfileLoaded) {
          final profile = state.profile;
          return _buildBody(context, profile);
        }

        return const SizedBox.shrink();
      },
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
              child: const Icon(
                Icons.logout_rounded,
                color: Colors.redAccent,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              'Sign Out',
              style: AppTextStyles.title18Black.copyWith(
                fontWeight: FontWeight.bold,
              ),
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
              context.read<TechnicianProfileCubit>().logout().then((_) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteNames.selectRoleScreen,
                  (route) => false,
                );
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Text(
              'Sign Out',
              style: AppTextStyles.title16BlackBold.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, TechnicianProfileModel profile) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
        child: Column(
          children: [
            _buildHeader(context),
            SizedBox(height: SizeConfig.height * 0.03),
            _buildProfileHeader(profile),
            SizedBox(height: SizeConfig.height * 0.04),
            _buildStatsCards(profile),
            SizedBox(height: SizeConfig.height * 0.04),
            _buildSettingsList(context, profile),
            SizedBox(height: SizeConfig.height * 0.02),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          Text(
            "Technician Profile",
            style: AppTextStyles.title18Black.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(TechnicianProfileModel profile) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 3),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(65),
                child: profile.imageUrl.isNotEmpty
                    ? Image.network(
                        profile.imageUrl,
                        height: 130,
                        width: 130,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            _buildPlaceholderImage(),
                      )
                    : _buildPlaceholderImage(),
              ),
            ),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: profile.isOnline ? const Color(0xFF22C55E) : Colors.grey,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.02),
        Text(profile.fullName, style: AppTextStyles.title24BlackBold),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star, color: Color(0xFFEAB308), size: 18),
            const SizedBox(width: 4),
            Text(
              "${profile.rating} Rating (${profile.reviewCount} reviews)",
              style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
            ),
          ],
        ),
        Text(
          profile.specialty,
          style: AppTextStyles.title16BlackBold.copyWith(
            color: AppColors.primary,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: Color(0xFF64748B), size: 16),
            const SizedBox(width: 4),
            Text(
              profile.location,
              style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      height: 130,
      width: 130,
      color: Colors.grey.shade200,
      child: const Icon(Icons.person, size: 60, color: Colors.grey),
    );
  }

  Widget _buildStatsCards(TechnicianProfileModel profile) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            "COMPLETED JOBS",
            profile.completedJobs.toString(),
            "Total",
            const Color(0xFFFEF9C3),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            "EARNINGS",
            "\$${profile.earnings.toStringAsFixed(0)}",
            "Total",
            const Color(0xFFF1F5F9),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String subtitle,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.title16Grey.copyWith(
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              FittedBox(
                child: Text(
                  value,
                  style: AppTextStyles.title24BlackBold.copyWith(fontSize: 24),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: subtitle.contains("+")
                      ? const Color(0xFF22C55E)
                      : const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsList(
    BuildContext context,
    TechnicianProfileModel profile,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Account Settings",
          style: AppTextStyles.title18Black.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: SizeConfig.height * 0.02),
        _buildSettingTile(
          icon: Icons.bolt,
          iconColor: const Color(0xFF22C55E),
          title: "Online Status",
          subtitle: profile.isOnline ? "Ready for new jobs" : "Offline",
          trailing: Switch(
            value: profile.isOnline,
            onChanged: (v) =>
                context.read<TechnicianProfileCubit>().toggleOnlineStatus(v),
            activeThumbColor: Colors.white,
            activeTrackColor: AppColors.primary,
          ),
        ),
        _buildSettingTile(
          icon: Icons.person_outline,
          title: "Edit Profile",
          onTap: () {
            CustomQuickAlert.info(
              title: "Edit Profile",
              message: "Profile editing will be available in the next update.",
            );
          },
        ),
        _buildSettingTile(
          icon: Icons.handyman_outlined,
          title: "Services & Specialties",
          onTap: () {
            CustomQuickAlert.info(
              title: "Services",
              message: "Manage your services and specialties here shortly.",
            );
          },
        ),
        _buildSettingTile(
          icon: Icons.account_balance_wallet_outlined,
          title: "Payout Methods",
          onTap: () {
            CustomQuickAlert.info(
              title: "Payouts",
              message: "Secure your payout methods in the upcoming release.",
            );
          },
        ),
        _buildSettingTile(
          icon: Icons.logout,
          iconColor: const Color(0xFFEF4444),
          title: "Logout",
          textColor: const Color(0xFFEF4444),
          onTap: () => _showLogoutDialog(context),
        ),
      ],
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    Color? iconColor,
    required String title,
    String? subtitle,
    Widget? trailing,
    Color? textColor,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (iconColor ?? const Color(0xFF0F172A)).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: iconColor ?? const Color(0xFF0F172A),
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: AppTextStyles.title16BlackBold.copyWith(
            fontSize: 15,
            color: textColor,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
              )
            : null,
        trailing:
            trailing ??
            const Icon(Icons.chevron_right, size: 20, color: Color(0xFF94A3B8)),
      ),
    );
  }
}
