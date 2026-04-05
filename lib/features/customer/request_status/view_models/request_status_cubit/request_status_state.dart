import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';

abstract class RequestStatusState {
  final RequestDetailsModel details;
  RequestStatusState(this.details);
}

class RequestStatusLoading extends RequestStatusState {
  RequestStatusLoading(super.details);
}

class RequestStatusSearching extends RequestStatusState {
  final int remainingSeconds;
  final List<RequestDetailsModel> nearbyPros;

  RequestStatusSearching(
    super.details, {
    this.remainingSeconds = 120,
    this.nearbyPros = const [],
  });
}

class RequestStatusAssigned extends RequestStatusState {
  RequestStatusAssigned(super.details);
}

class RequestStatusCancelled extends RequestStatusState {
  RequestStatusCancelled(super.details);
}
