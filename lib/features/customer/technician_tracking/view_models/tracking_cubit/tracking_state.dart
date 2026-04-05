import 'package:get_fix/features/customer/technician_tracking/models/tracking_details_model.dart';

abstract class TrackingState {
  final TrackingDetailsModel details;
  TrackingState(this.details);
}

class TrackingLoading extends TrackingState {
  TrackingLoading(super.details);
}

class TrackingActive extends TrackingState {
  TrackingActive(super.details);
}

class TrackingArrived extends TrackingState {
  TrackingArrived(super.details);
}
