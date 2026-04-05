abstract class ServiceRequestState {}

class ServiceRequestInitial extends ServiceRequestState {}

class ServiceRequestUpdated extends ServiceRequestState {
  final List<String> selectedPhotos;
  final bool requestSpecific;
  final bool sendToAll;

  ServiceRequestUpdated({
    required this.selectedPhotos,
    required this.requestSpecific,
    required this.sendToAll,
  });
}

class ServiceRequestSubmitting extends ServiceRequestState {}

class ServiceRequestSuccess extends ServiceRequestState {
  final String requestId;
  final bool isGlobal;
  ServiceRequestSuccess(this.requestId, {required this.isGlobal});
}

class ServiceRequestError extends ServiceRequestState {
  final String message;
  ServiceRequestError(this.message);
}
