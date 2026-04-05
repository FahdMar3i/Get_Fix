import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class AssignedTechnicianCard extends StatelessWidget {
  final RequestDetailsModel details;

  const AssignedTechnicianCard({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "YOUR TECHNICIAN",
                      style: AppTextStyles.title16Grey.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFFFD700), // Yellow header
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      details.assignedTechnicianName ?? "Alex Johnson",
                      style: AppTextStyles.title20BlackBold.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          "${details.assignedTechnicianRating ?? 4.98} • ${details.serviceCategory}",
                          style: AppTextStyles.title14Grey.copyWith(
                            color: const Color(0xFF64748B),
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // View Profile Button
                    InkWell(
                      onTap: () {
                        // Navigate to profile
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.person_outline, size: 18, color: Color(0xFF1E293B)),
                            const SizedBox(width: 8),
                            Text(
                              "View Profile",
                              style: AppTextStyles.title14Black.copyWith(
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Profile Image
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  width: 90,
                  height: 90,
                  child: (details.assignedTechnicianAvatar != null && details.assignedTechnicianAvatar!.isNotEmpty)
                      ? Image.network(details.assignedTechnicianAvatar!, fit: BoxFit.cover)
                      : Container(
                          color: const Color(0xFFF1F5F9),
                          child: const Icon(Icons.person, color: Colors.grey, size: 40),
                        ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Action Buttons Row
        Row(
          children: [
            Expanded(
              child: CustomElevatedButton(
                name: "Call ${details.assignedTechnicianName?.split(" ")[0] ?? "Alex"}",
                icon: Icons.phone_rounded,
                iconColor: Colors.black,
                backgroundColor: AppColors.primary, // Yellow
                textStyle: AppTextStyles.title16BlackBold.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
                onPressed: () {
                  CustomQuickAlert.warning(
                    title: "Coming Soon",
                    message: "Phone calls will be available in the next update!",
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomElevatedButton(
                name: "Message",
                icon: Icons.chat_bubble_rounded,
                iconColor: Colors.white,
                backgroundColor: const Color(0xFF131A26), // Dark Blue/Black
                textStyle: AppTextStyles.title16BlackBold.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
                onPressed: () async {
                  if (details.technicianId == null) return;
                  
                  CustomQuickAlert.loading();
                  try {
                    final currentUserId = Supabase.instance.client.auth.currentUser!.id;
                    final chatRoom = await context.read<ChatCubit>().findOrCreateRoom(currentUserId, details.technicianId!);
                    CustomQuickAlert.dismiss();
                    
                    if (context.mounted && chatRoom != null) {
                      Navigator.pushNamed(
                        context,
                        RouteNames.chatDetailScreen,
                        arguments: chatRoom,
                      );
                    }
                  } catch (e) {
                    CustomQuickAlert.dismiss();
                    CustomQuickAlert.error(
                      title: "Error",
                      message: "Failed to open chat: ${e.toString()}",
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
