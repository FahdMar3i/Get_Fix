import 'package:get_fix/features/customer/technician_profile/models/review_model.dart';

abstract class TechnicianProfileState {}

class TechnicianProfileInitial extends TechnicianProfileState {}

class TechnicianProfileLoading extends TechnicianProfileState {}

class TechnicianProfileLoaded extends TechnicianProfileState {
  final List<ReviewModel> reviews;
  final int reviewsCount;
  final double averageRating;

  TechnicianProfileLoaded({
    required this.reviews,
    required this.reviewsCount,
    required this.averageRating,
  });
}

class TechnicianProfileError extends TechnicianProfileState {
  final String message;
  TechnicianProfileError(this.message);
}
