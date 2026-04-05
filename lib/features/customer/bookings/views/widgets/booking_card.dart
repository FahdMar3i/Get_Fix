import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/customer/bookings/models/booking_model.dart';
import 'package:get_fix/features/customer/job_completed/models/job_completed_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;
  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const Divider(height: 24, thickness: 0.5),
          _buildTechnicianInfo(),
          const SizedBox(height: 16),
          _buildServiceInfo(),
          const SizedBox(height: 16),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Booking #${booking.id.substring(0, 5).toUpperCase()}",
              style: AppTextStyles.title16BlackBold,
            ),
            const SizedBox(height: 4),
            Text(
              DateFormat('MMM d, yyyy • hh:mm a').format(booking.createdAt),
              style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
            ),
          ],
        ),
        _buildStatusBadge(),
      ],
    );
  }

  Widget _buildStatusBadge() {
    Color bgColor;
    Color textColor;
    String statusValue = booking.status.toLowerCase();
    String statusLabel = statusValue.toUpperCase().replaceAll('_', ' ');

    switch (statusValue) {
      case 'accepted':
        bgColor = const Color(0xFFDCFCE7);
        textColor = const Color(0xFF166534);
        break;
      case 'in_progress':
        bgColor = const Color(0xFFDBEAFE);
        textColor = const Color(0xFF1E40AF);
        break;
      case 'completed':
        bgColor = const Color(0xFFF0FDF4); // Lighter green for completed
        textColor = const Color(0xFF15803D);
        statusLabel = "COMPLETED";
        break;
      case 'rejected':
      case 'canceled':
        bgColor = const Color(0xFFFEE2E2);
        textColor = const Color(0xFF991B1B);
        statusLabel = statusValue.toUpperCase();
        break;
      default:
        bgColor = const Color(0xFFFEF9C3);
        textColor = const Color(0xFF854D0E);
        statusLabel = "PENDING";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        statusLabel,
        style: AppTextStyles.title16BlackBold.copyWith(
          fontSize: 10,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildTechnicianInfo() {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: const Color(0xFFF1F5F9),
          backgroundImage: (booking.technicianImage != null && booking.technicianImage!.isNotEmpty)
              ? NetworkImage(booking.technicianImage!)
              : null,
          child: booking.technicianId == null 
              ? const Icon(Icons.search_rounded, size: 20, color: AppColors.primary) 
              : (booking.technicianImage == null ? const Icon(Icons.person, size: 20, color: Colors.grey) : null),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                booking.technicianName ?? "Provider Assigned",
                style: AppTextStyles.title16BlackBold.copyWith(fontSize: 14),
              ),
              Text(
                booking.specialty ?? "Service Specialist",
                style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServiceInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          booking.description,
          style: AppTextStyles.title16Grey.copyWith(fontSize: 13),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Text(
          "Price Offer: \$${booking.priceOffer.toStringAsFixed(2)}",
          style: AppTextStyles.title16BlackBold.copyWith(
            fontSize: 14,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              final status = booking.status.toLowerCase();
              if (status == 'completed') {
                // Go to Job Completed screen
                final jobModel = JobCompletedModel(
                  technicianName: booking.technicianName ?? 'Technician',
                  technicianImage: booking.technicianImage ?? '',
                  technicianId: booking.technicianId ?? '',
                  requestId: booking.id,
                  completedAt: booking.createdAt,
                  totalPrice: booking.priceOffer,
                  paymentMethod: 'Cash',
                  serviceLocation: 'Local',
                );
                Navigator.pushNamed(
                  context,
                  RouteNames.jobCompletedScreen,
                  arguments: jobModel,
                );
              } else if (booking.technicianId == null || status == 'pending') {
                // Still searching — go to request status (searching state)
                Navigator.pushNamed(
                  context,
                  RouteNames.requestStatusScreen,
                  arguments: booking.id,
                );
              } else {
                // Technician assigned (accepted / in_progress) — go to request status
                Navigator.pushNamed(
                  context,
                  RouteNames.requestStatusScreen,
                  arguments: booking.id,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF8FAFC),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              minimumSize: const Size(double.infinity, 40),
            ),
            child: Text(
              "Details",
              style: AppTextStyles.title16BlackBold.copyWith(fontSize: 13),
            ),
          ),
        ),
        const SizedBox(width: 12),
        if (booking.isActive)
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                if (booking.technicianId == null) {
                  // Cancel logic placeholder
                  CustomQuickAlert.warning(
                    title: "Cancel Booking",
                    message: "Are you sure you want to cancel this request?",
                  );
                } else if (booking.status == 'in_progress') {
                  // Track logic
                } else {
                  // Chat logic with loading state
                  final chatCubit = context.read<ChatCubit>();
                  
                  CustomQuickAlert.loading();
                  
                  chatCubit.findOrCreateRoom(
                    booking.customerId ?? "", 
                    booking.technicianId!
                  ).then((room) {
                    CustomQuickAlert.dismiss();
                    if (room != null) {
                      Navigator.pushNamed(
                        context,
                        RouteNames.chatDetailScreen,
                        arguments: room,
                      );
                    } else {
                      CustomQuickAlert.error(
                        title: "Error", 
                        message: "Could not initialize chat room."
                      );
                    }
                  });
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: const Size(double.infinity, 40),
              ),
              child: Text(
                booking.technicianId == null 
                    ? "Cancel" 
                    : (booking.status == 'in_progress' ? "Track" : "Chat"),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
