import 'package:get_fix/features/home/technician_home/models/technician_profile_model.dart';

abstract class TechnicianProfileState {}

class TechnicianProfileInitial extends TechnicianProfileState {}

class TechnicianProfileLoading extends TechnicianProfileState {}

class TechnicianProfileLoaded extends TechnicianProfileState {
  final TechnicianProfileModel profile;
  TechnicianProfileLoaded(this.profile);
}

class TechnicianProfileError extends TechnicianProfileState {
  final String message;
  TechnicianProfileError(this.message);
}

class TechnicianProfileToggleLoading extends TechnicianProfileState {
  final TechnicianProfileModel currentProfile;
  TechnicianProfileToggleLoading(this.currentProfile);
}
