import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_cubit.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_state.dart';

class RequestStatusHeader extends StatelessWidget {
  const RequestStatusHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestStatusCubit, RequestStatusState>(
      builder: (context, state) {
        bool isAssigned = state is RequestStatusAssigned;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 32),
              // Multi-layered Yellow search icon (Glow Effect)
              Pulse(
                infinite: !isAssigned,
                duration: const Duration(milliseconds: 2500),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Container(
                      width: 85,
                      height: 85,
                      decoration: BoxDecoration(
                        color: isAssigned ? Colors.green : AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: (isAssigned ? Colors.green : AppColors.primary).withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(
                        isAssigned ? Icons.check_circle_rounded : Icons.search_rounded,
                        color: isAssigned ? Colors.white : Colors.black,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text(
                state is RequestStatusLoading
                  ? "Loading Details..."
                  : (isAssigned 
                      ? (state.details.status == 'accepted' 
                          ? "Professional Assigned!" 
                          : "Awaiting Approval...")
                      : "Searching for Pro..."),
                textAlign: TextAlign.center,
                style: AppTextStyles.title20BlackBold.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  isAssigned 
                    ? (state.details.status == 'accepted'
                        ? "We've found the best technician for your request. They are on their way!"
                        : "We've notified ${state.details.assignedTechnicianName ?? 'the technician'}. Waiting for them to accept the job.")
                    : "Connecting you with the best available professionals nearby. Please stay on this screen.",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title16Grey.copyWith(
                    height: 1.5,
                    fontSize: 16,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Progress Bar
              if (!isAssigned && state is RequestStatusSearching) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      value: (120 - state.remainingSeconds) / 120,
                      backgroundColor: const Color(0xFFE2E8F0),
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      minHeight: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "ESTIMATED WAIT: \${_formatDuration(state.remainingSeconds)}",
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.8,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return "\${minutes.toString().padLeft(2, '0')}:\${remainingSeconds.toString().padLeft(2, '0')}";
  }
}
