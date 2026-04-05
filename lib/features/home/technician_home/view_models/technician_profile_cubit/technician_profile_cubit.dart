import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/home/technician_home/models/technician_profile_model.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_profile_cubit/technician_profile_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TechnicianProfileCubit extends Cubit<TechnicianProfileState> {
  final _supabase = Supabase.instance.client;

  TechnicianProfileCubit() : super(TechnicianProfileInitial());

  Future<void> fetchTechnicianProfile() async {
    emit(TechnicianProfileLoading());
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        emit(TechnicianProfileError("User not logged in"));
        return;
      }

      final String userId = user.id;

      // 1. Fetch profile data
      final profileResponse = await _supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();

      // 2. Fetch technician specific data
      final technicianResponse = await _supabase
          .from('technicians')
          .select()
          .eq('id', userId)
          .single();

      // 3. Calculate earnings from completed service requests
      final serviceRequests = await _supabase
          .from('service_requests')
          .select('price_offer')
          .eq('technician_id', userId)
          .eq('status', 'completed');

      double totalEarnings = 0;
      for (var req in serviceRequests) {
        final rawPrice = req['price_offer']?.toString() ?? '0';
        // Robust price parsing: remove any non-digit/non-dot characters
        final cleanPrice = rawPrice.replaceAll(RegExp(r'[^0-9.]'), '');
        totalEarnings += double.tryParse(cleanPrice) ?? 0.0;
      }

      // 4. Fetch review count
      final reviewsRes = await _supabase
          .from('reviews')
          .select()
          .eq('technician_id', userId);
      
      final int reviewCount = (reviewsRes as List).length;

      // 5. Finalize profile with consistent stats
      final int dbCompletedJobs = technicianResponse['completed_jobs'] ?? 0;
      final int completedJobs = (dbCompletedJobs > serviceRequests.length) 
          ? dbCompletedJobs 
          : serviceRequests.length;

      final profile = TechnicianProfileModel.fromMap(
        profileMap: profileResponse,
        technicianMap: technicianResponse,
        earnings: totalEarnings,
        reviewCount: reviewCount,
      ).copyWith(completedJobs: completedJobs);

      emit(TechnicianProfileLoaded(profile));
    } catch (e) {
      emit(TechnicianProfileError("Failed to load profile: ${e.toString()}"));
    }
  }

  Future<void> toggleOnlineStatus(bool newStatus) async {
    final currentState = state;
    if (currentState is! TechnicianProfileLoaded) return;

    final oldProfile = currentState.profile;
    
    // Optimistic UI update
    emit(TechnicianProfileLoaded(oldProfile.copyWith(isOnline: newStatus)));
    
    try {
      await _supabase
          .from('technicians')
          .update({'is_online': newStatus})
          .eq('id', oldProfile.id);
    } catch (e) {
      // Revert if error
      emit(TechnicianProfileLoaded(oldProfile));
    }
  }

  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();
    } catch (_) {}
  }
}
