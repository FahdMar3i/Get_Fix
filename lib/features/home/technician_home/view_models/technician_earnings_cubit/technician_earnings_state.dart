import 'package:get_fix/features/home/technician_home/models/job_model.dart';

abstract class TechnicianEarningsState {}

class TechnicianEarningsInitial extends TechnicianEarningsState {}

class TechnicianEarningsLoading extends TechnicianEarningsState {}

class TechnicianEarningsLoaded extends TechnicianEarningsState {
  final double totalBalance;
  final double todayEarnings;
  final int completedJobsCount;
  final List<JobModel> history;

  TechnicianEarningsLoaded({
    required this.totalBalance,
    required this.todayEarnings,
    required this.completedJobsCount,
    required this.history,
  });
}

class TechnicianEarningsError extends TechnicianEarningsState {
  final String message;
  TechnicianEarningsError(this.message);
}
