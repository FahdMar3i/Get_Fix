import 'package:get_fix/features/home/technician_home/models/job_model.dart';

abstract class TechnicianHomeState {}

class TechnicianHomeInitial extends TechnicianHomeState {}

class TechnicianHomeLoading extends TechnicianHomeState {}

class TechnicianHomeLoaded extends TechnicianHomeState {
  final bool isOnline;
  final num totalRevenue;
  final int completedJobs;
  final int activeJobs;
  final String fullName;
  final String profileImageUrl;
  final List<JobModel> incomingRequests;
  final List<JobModel> todaysJobs;

  TechnicianHomeLoaded({
    required this.isOnline,
    required this.totalRevenue,
    required this.completedJobs,
    required this.activeJobs,
    required this.fullName,
    required this.profileImageUrl,
    required this.incomingRequests,
    required this.todaysJobs,
  });

  TechnicianHomeLoaded copyWith({
    bool? isOnline,
    num? totalRevenue,
    int? completedJobs,
    int? activeJobs,
    String? fullName,
    String? profileImageUrl,
    List<JobModel>? incomingRequests,
    List<JobModel>? todaysJobs,
  }) {
    return TechnicianHomeLoaded(
      isOnline: isOnline ?? this.isOnline,
      totalRevenue: totalRevenue ?? this.totalRevenue,
      completedJobs: completedJobs ?? this.completedJobs,
      activeJobs: activeJobs ?? this.activeJobs,
      fullName: fullName ?? this.fullName,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      incomingRequests: incomingRequests ?? this.incomingRequests,
      todaysJobs: todaysJobs ?? this.todaysJobs,
    );
  }
}

class TechnicianHomeError extends TechnicianHomeState {
  final String message;
  TechnicianHomeError(this.message);
}

class TechnicianHomeStatusChanged extends TechnicianHomeState {
  final bool isOnline;
  TechnicianHomeStatusChanged(this.isOnline);
}

class TechnicianHomeJobAccepted extends TechnicianHomeState {
  final JobModel job;
  TechnicianHomeJobAccepted(this.job);
}

class TechnicianHomeJobRejected extends TechnicianHomeState {}

class TechnicianHomeJobStarted extends TechnicianHomeState {
  final String jobId;
  TechnicianHomeJobStarted(this.jobId);
}

class TechnicianHomeJobCompleted extends TechnicianHomeState {
  final String jobId;
  TechnicianHomeJobCompleted(this.jobId);
}
