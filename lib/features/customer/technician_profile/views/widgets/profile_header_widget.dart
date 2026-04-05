import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final TechnicianModel technician;

  const ProfileHeaderWidget({super.key, required this.technician});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Avatar with Online dot and Gold border
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFFD700), width: 3), // Gold border
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: _buildAvatarImage(),
              ),
            ),
            // Online Indicator Status
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E), // Vibrant Green
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
              ),
            )
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.02),
        // Technician Name
        Text(
          technician.name,
          style: AppTextStyles.title24BlackBold.copyWith(fontSize: 24),
        ),
        SizedBox(height: 6),
        // Specialty And Experience with Verified icon
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.verified, color: AppColors.primary, size: 18),
            const SizedBox(width: 6),
            Text(
              "${technician.specialty} • ${technician.yearsExp} years exp.",
              style: AppTextStyles.title16Grey.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.03),
        // Actions
        Row(
          children: [
            Expanded(
              child: CustomElevatedButton(
                name: "Message",
                onPressed: () {
                  final customerId = Supabase.instance.client.auth.currentUser!.id;
                  context.read<ChatCubit>().findOrCreateRoom(customerId, technician.id);
                },
                height: 50,
                backgroundColor: const Color(0xFFFEF9C3), // Pale yellow
                textStyle: AppTextStyles.title16BlackBold.copyWith(
                  fontSize: 15,
                  color: const Color(0xFF854D0E), // Brownish text
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF1F5F9), // Slate 100
                  elevation: 0,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Portfolio",
                  style: AppTextStyles.title16BlackBold.copyWith(
                    fontSize: 15,
                    color: const Color(0xFF475569),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAvatarImage() {
    if (technician.imageUrl.isEmpty) {
      return Container(
        width: 100,
        height: 100,
        color: const Color(0xFFE2E8F0),
        child: const Icon(Icons.person, color: Color(0xFF94A3B8), size: 50),
      );
    }
    
    if (technician.imageUrl.startsWith('http')) {
      return Image.network(
        technician.imageUrl,
        width: 100,
        height: 100,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _fallbackAvatar(),
      );
    }

    return Image.asset(
      technician.imageUrl,
      width: 100,
      height: 100,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _fallbackAvatar(),
    );
  }

  Widget _fallbackAvatar() {
    return Container(
      width: 100,
      height: 100,
      color: const Color(0xFFE2E8F0),
      child: const Icon(Icons.person, color: Color(0xFF94A3B8), size: 50),
    );
  }
}
