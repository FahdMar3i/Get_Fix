import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class RequestServiceBottomBar extends StatelessWidget {
  final TechnicianModel technician;
  final String? requestId;

  const RequestServiceBottomBar({
    super.key,
    required this.technician,
    this.requestId,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    bool isDirectBooking = requestId != null;

    return Container(
      padding: EdgeInsets.only(
        left: SizeConfig.width * 0.05,
        right: SizeConfig.width * 0.05,
        top: 16,
        bottom: 24,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE2E8F0),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Price Info Left
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Service Call",
                style: AppTextStyles.title16Grey.copyWith(
                  fontSize: 12,
                  color: const Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "EGP ${technician.servicePrice.toStringAsFixed(0)}",
                style: AppTextStyles.title24BlackBold.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(width: 24),
          // Yellow Button
          Expanded(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700),
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 54),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              icon: Icon(isDirectBooking ? Icons.bolt : Icons.event_note, size: 20),
              label: Text(
                isDirectBooking ? "BOOK NOW" : "REQUEST SERVICE",
                style: AppTextStyles.title16BlackBold.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              onPressed: () async {
                if (isDirectBooking) {
                  CustomQuickAlert.loading();
                  try {
                    // 1. Assign Tech to Request
                    await context.read<RequestStatusCubit>().assignTechnician(technician.id);
                    
                    // 2. Open Chat (Silently to ensure room exists)
                    final currentUserId = Supabase.instance.client.auth.currentUser!.id;
                    await context.read<ChatCubit>().findOrCreateRoom(currentUserId, technician.id);

                    CustomQuickAlert.dismiss();
                    
                    if (context.mounted) {
                      // Pop back to RequestStatusScreen
                      Navigator.pop(context);
                      
                      CustomQuickAlert.success(
                        title: "Booked Successfully!",
                        message: "Technician is now assigned to your request.",
                      );
                    }
                  } catch (e) {
                     CustomQuickAlert.dismiss();
                     debugPrint("Booking Flow Error: $e");
                  }
                } else {
                  Navigator.pushNamed(
                    context,
                    RouteNames.serviceRequestScreen,
                    arguments: technician,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
