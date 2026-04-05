import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_state.dart';

class TechnicianHeader extends StatelessWidget {
  const TechnicianHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianHomeCubit, TechnicianHomeState>(
      builder: (context, state) {
        if (state is TechnicianHomeLoaded) {
          final isOnline = state.isOnline;
          final profileImageUrl = state.profileImageUrl;
          final fullName = state.fullName;

          return Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, 'technicianProfileScreen'),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: profileImageUrl.isNotEmpty
                      ? Image.network(
                          profileImageUrl,
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
                        )
                      : _buildPlaceholder(),
                ),
              ),
              SizedBox(width: SizeConfig.width * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "GetFix",
                    style: AppTextStyles.title24BlackBold.copyWith(fontSize: 18),
                  ),
                  Text(
                    fullName,
                    style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  Text(
                    isOnline ? "ONLINE" : "OFFLINE",
                    style: AppTextStyles.title16BlackBold.copyWith(
                      fontSize: 12,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  SizedBox(width: SizeConfig.width * 0.02),
                  Switch(
                    value: isOnline,
                    onChanged: (value) => context.read<TechnicianHomeCubit>().toggleOnlineStatus(value),
                    activeThumbColor: AppColors.primary,
                    activeTrackColor: AppColors.primary.withOpacity(0.3),
                  ),
                ],
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: 50,
      width: 50,
      color: Colors.grey.shade200,
      child: const Icon(Icons.person, color: Colors.grey),
    );
  }
}
