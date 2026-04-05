import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';
import 'package:get_fix/features/customer/technician_tracking/models/tracking_details_model.dart';
import 'tracking_state.dart';

class TrackingCubit extends Cubit<TrackingState> {
  Timer? _timer;
  
  TrackingCubit(RequestDetailsModel extDetails) 
      : super(TrackingActive(
          TrackingDetailsModel(
            estimatedMinutes: 8,
            statusText: "On time",
            technicianName: extDetails.assignedTechnicianName ?? "Marcus Thorne",
            technicianAvatar: (extDetails.assignedTechnicianAvatar != null && extDetails.assignedTechnicianAvatar!.isNotEmpty) 
                ? extDetails.assignedTechnicianAvatar! 
                : "https://placehold.co/100", 
            technicianRole: extDetails.assignedTechnicianCategory ?? "Master Plumber",
            technicianRating: extDetails.assignedTechnicianRating ?? 4.98,
            jobTitle: extDetails.serviceName.isEmpty ? "Leaking Kitchen Faucet" : extDetails.serviceName,
            jobSubtitle: extDetails.serviceCategory.isEmpty ? "Emergency Repair • #GF-8821" : extDetails.serviceCategory,
            locationTitle: "Home",
            locationSubtitle: extDetails.address ?? "452 Oak Lane, Apt 4B",
          ),
        ));

  void startTracking() {
    // Simulate real-time countdown
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (state is TrackingActive) {
        int currentMinutes = state.details.estimatedMinutes;
        if (currentMinutes > 1) {
          final updatedDetails = TrackingDetailsModel(
            estimatedMinutes: currentMinutes - 1,
            statusText: state.details.statusText,
            technicianName: state.details.technicianName,
            technicianAvatar: state.details.technicianAvatar,
            technicianRole: state.details.technicianRole,
            technicianRating: state.details.technicianRating,
            jobTitle: state.details.jobTitle,
            jobSubtitle: state.details.jobSubtitle,
            locationTitle: state.details.locationTitle,
            locationSubtitle: state.details.locationSubtitle,
          );
          emit(TrackingActive(updatedDetails));
        } else {
          // Arrived
          timer.cancel();
          final arrivedDetails = TrackingDetailsModel(
            estimatedMinutes: 0,
            statusText: "Arrived",
            technicianName: state.details.technicianName,
            technicianAvatar: state.details.technicianAvatar,
            technicianRole: state.details.technicianRole,
            technicianRating: state.details.technicianRating,
            jobTitle: state.details.jobTitle,
            jobSubtitle: state.details.jobSubtitle,
            locationTitle: state.details.locationTitle,
            locationSubtitle: state.details.locationSubtitle,
          );
          emit(TrackingArrived(arrivedDetails));
        }
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
