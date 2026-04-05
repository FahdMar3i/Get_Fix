import 'dart:io';

abstract class TechnicianSignupState {}

class TechnicianSignupInitial extends TechnicianSignupState {}

class TechnicianSignupLoading extends TechnicianSignupState {}

class TechnicianSignupSuccess extends TechnicianSignupState {
  final String message;
  TechnicianSignupSuccess(this.message);
}

class TechnicianSignupFailure extends TechnicianSignupState {
  final String errMessage;
  TechnicianSignupFailure(this.errMessage);
}

class TechnicianSignupImagePicked extends TechnicianSignupState {
  final File file;
  TechnicianSignupImagePicked(this.file);
}

class TechnicianSignupProfilePhotoPicked extends TechnicianSignupState {
  final File file;
  TechnicianSignupProfilePhotoPicked(this.file);
}

class TechnicianSignupLocationSelected extends TechnicianSignupState {
  final double lat;
  final double lng;
  TechnicianSignupLocationSelected(this.lat, this.lng);
}

class TechnicianSignupPasswordVisibilityChanged extends TechnicianSignupState {
  final bool isVisible;
  TechnicianSignupPasswordVisibilityChanged(this.isVisible);
}
