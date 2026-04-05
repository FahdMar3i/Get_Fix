import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_cubit.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_state.dart';

class TargetTechniciansSection extends StatelessWidget {
  final TechnicianModel? technician;
  const TargetTechniciansSection({super.key, this.technician});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Target Technicians",
          style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 12),
        BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
          builder: (context, state) {
            bool requestSpecific = true;
            bool sendToAll = false;

            if (state is ServiceRequestUpdated) {
              requestSpecific = state.requestSpecific;
              sendToAll = state.sendToAll;
            }

            return Column(
              children: [
                _TargetTechnicianItem(
                  title: "Request this technician",
                  subtitle: technician != null
                      ? "${technician!.name} (${technician!.specialty})"
                      : "Direct request to tech",
                  icon: Icons.person_add_alt_1_rounded,
                  iconBackgroundColor: const Color(0xFFFEF9C3),
                  iconColor: const Color(0xFFEAB308),
                  value: requestSpecific,
                  onChanged: (val) {
                    context.read<ServiceRequestCubit>().toggleRequestSpecific(
                      val,
                    );
                  },
                ),
                const SizedBox(height: 12),
                _TargetTechnicianItem(
                  title: "Send to all nearby",
                  subtitle: "Broadcast to 15+ pros",
                  icon: Icons.group_work_rounded,
                  iconBackgroundColor: const Color(0xFFF1F5F9),
                  iconColor: const Color(0xFF64748B),
                  value: sendToAll,
                  onChanged: (val) {
                    context.read<ServiceRequestCubit>().toggleSendToAll(val);
                  },
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _TargetTechnicianItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBackgroundColor;
  final Color iconColor;
  final bool value;
  final Function(bool) onChanged;

  const _TargetTechnicianItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBackgroundColor,
    required this.iconColor,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.title16BlackBold.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 12,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: const Color(0xFFFFD700),
            activeColor: Colors.white,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: const Color(0xFFE2E8F0),
          ),
        ],
      ),
    );
  }
}
