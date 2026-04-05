import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/helper/location_helper.dart';
import 'package:get_fix/core/notifications/fcm_notification.dart';
import 'package:get_fix/features/home/technician_home/models/job_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'technician_home_state.dart';

class TechnicianHomeCubit extends Cubit<TechnicianHomeState> {
  TechnicianHomeCubit() : super(TechnicianHomeInitial());

  final _supabase = Supabase.instance.client;
  final _notifications = NotificationsHelper();

  Future<void> initHome() async {
    emit(TechnicianHomeLoading());
    await fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;
      final userId = user.id;
      final myLocation = await LocationHelper.getCurrentLocation();

      // 1. Get Profile and Technician Data
      final profileRes = await _supabase.from('profiles').select('full_name, image_url').eq('id', userId).single();

      final techRes = await _supabase
          .from('technicians')
          .select('is_online, specialty, completed_jobs, rating')
          .eq('id', userId)
          .maybeSingle();

      String fullName = profileRes['full_name'] ?? 'Technician';
      String profileImageUrl = profileRes['image_url'] ?? '';
      bool isOnline = techRes?['is_online'] ?? false;
      int dbCompletedJobs = techRes?['completed_jobs'] ?? 0;

      // 2. Fetch All Service Requests to calculate stats (Completed & Incoming)
      final allRequestsRes = await _supabase.from('service_requests').select('*, profiles!customer_id(*)').eq('technician_id', userId);

      List<dynamic> allRequests = allRequestsRes as List;

      // Calculate Lifetime Stats
      final completedRequests = allRequests.where((r) => r['status'] == 'completed').toList();
      int completedCount = (dbCompletedJobs > completedRequests.length) ? dbCompletedJobs : completedRequests.length;

      double totalRev = 0;
      for (var req in completedRequests) {
        final rawPrice = req['price_offer']?.toString() ?? '0';
        final cleanPrice = rawPrice.replaceAll(RegExp(r'[^0-9.]'), '');
        totalRev += double.tryParse(cleanPrice) ?? 0.0;
      }

      // Filter Incoming (Pending)
      List<JobModel> incomingList = allRequests.where((r) => r['status'] == 'pending').map((e) {
        var job = JobModel.fromMap(e);
        if (myLocation != null && job.coordinates != null) {
          double dist = LocationHelper.calculateDistance(myLocation, job.coordinates!);
          job = job.copyWith(distance: dist);
        }
        return job;
      }).toList();

      // Filter Today's Jobs (Accepted, In Progress, Completed today)
      List<JobModel> todaysJobs = allRequests.where((r) => ['accepted', 'in_progress', 'completed'].contains(r['status'])).map((e) {
        var job = JobModel.fromMap(e);
        if (myLocation != null && job.coordinates != null) {
          double dist = LocationHelper.calculateDistance(myLocation, job.coordinates!);
          job = job.copyWith(distance: dist);
        }
        return job;
      }).toList();

      // Sort today's jobs by date descending
      todaysJobs.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      int activeCount = todaysJobs.where((j) => j.status == 'accepted' || j.status == 'in_progress').length;

      emit(TechnicianHomeLoaded(
        isOnline: isOnline,
        totalRevenue: totalRev,
        completedJobs: completedCount,
        activeJobs: activeCount,
        fullName: fullName,
        profileImageUrl: profileImageUrl,
        incomingRequests: incomingList,
        todaysJobs: todaysJobs,
      ));
    } catch (e) {
      emit(TechnicianHomeError(e.toString()));
    }
  }

  Future<void> toggleOnlineStatus(bool status) async {
    try {
      await _supabase.from('technicians').update({'is_online': status}).eq('id', _supabase.auth.currentUser!.id);
      if (state is TechnicianHomeLoaded) {
        emit((state as TechnicianHomeLoaded).copyWith(isOnline: status));
      }
    } catch (e) {
      emit(TechnicianHomeError(e.toString()));
    }
  }

  Future<bool> acceptJob(String jobId) async {
    try {
      final res = await _supabase
          .from('service_requests')
          .update({'status': 'accepted'})
          .eq('id', jobId)
          .select('*, profiles!customer_id(*)')
          .single();

      var acceptedJob = JobModel.fromMap(res);

      // Notify customer
      if (acceptedJob.customerId != null) {
        _notifications.sendNotificationToUser(acceptedJob.customerId!,
            title: "Technician on the way!", body: "Your request has been accepted. View progress in the app.");
      }

      final myLocation = await LocationHelper.getCurrentLocation();
      if (myLocation != null && acceptedJob.coordinates != null) {
        double dist = LocationHelper.calculateDistance(myLocation, acceptedJob.coordinates!);
        acceptedJob = acceptedJob.copyWith(distance: dist);
      }

      await fetchHomeData();
      emit(TechnicianHomeJobAccepted(acceptedJob));
      return true;
    } catch (e) {
      emit(TechnicianHomeError(e.toString()));
      return false;
    }
  }

  Future<void> rejectJob(String jobId) async {
    try {
      await _supabase.from('service_requests').update({
        'status': 'pending',
        'technician_id': null,
      }).eq('id', jobId);
      await fetchHomeData();
      emit(TechnicianHomeJobRejected());
    } catch (e) {
      emit(TechnicianHomeError(e.toString()));
    }
  }

  Future<void> startJob(String jobId) async {
    try {
      emit(TechnicianHomeLoading());
      final res = await _supabase
          .from('service_requests')
          .update({'status': 'in_progress'})
          .eq('id', jobId)
          .select('customer_id')
          .single();

      // Notify customer
      _notifications.sendNotificationToUser(res['customer_id'],
          title: "Service Started!", body: "The technician has started work on your job.");

      await fetchHomeData();
      emit(TechnicianHomeJobStarted(jobId));
    } catch (e) {
      emit(TechnicianHomeError(e.toString()));
    }
  }

  Future<void> completeJob(String jobId) async {
    try {
      emit(TechnicianHomeLoading());
      final userId = _supabase.auth.currentUser!.id;

      // 1. Update status
      final jobData = await _supabase
          .from('service_requests')
          .update({'status': 'completed'})
          .eq('id', jobId)
          .select('customer_id')
          .single();

      // 2. Increment tech stats via RPC
      await _supabase.rpc('increment_completed_jobs', params: {'p_technician_id': userId});

      // 3. Notify customer
      _notifications.sendNotificationToUser(jobData['customer_id'],
          title: "Job Completed!", body: "Thank you for using GetFix. Please rate your technician.");

      await fetchHomeData();
      emit(TechnicianHomeJobCompleted(jobId));
    } catch (e) {
      emit(TechnicianHomeError(e.toString()));
    }
  }
}
