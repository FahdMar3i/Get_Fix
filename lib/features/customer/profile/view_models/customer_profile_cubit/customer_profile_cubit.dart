import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/customer/profile/models/customer_profile_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'customer_profile_state.dart';

class CustomerProfileCubit extends Cubit<CustomerProfileState> {
  CustomerProfileCubit() : super(CustomerProfileInitial());

  final _supabase = Supabase.instance.client;

  Future<void> getProfile() async {
    emit(CustomerProfileLoading());
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        emit(const CustomerProfileError('User not logged in'));
        return;
      }

      // Fetch profile & customer info
      final profileRes = await _supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (profileRes == null) {
        emit(const CustomerProfileError('Profile not found'));
        return;
      }

      final customerRes = await _supabase
          .from('customers')
          .select()
          .eq('id', userId)
          .maybeSingle();

      // Fetch counts separately (avoids type mismatch with Future.wait)
      final bookingsList = await _supabase
          .from('service_requests')
          .select('id')
          .eq('customer_id', userId);

      final reviewsList = await _supabase
          .from('reviews')
          .select('id')
          .eq('customer_id', userId);

      final profile = CustomerProfileModel.fromMap(
        profileRes,
        customerRes,
        bookingsCount: (bookingsList as List).length,
        reviewsCount: (reviewsList as List).length,
      );

      emit(CustomerProfileLoaded(profile));
    } catch (e) {
      emit(CustomerProfileError(e.toString()));
    }
  }

  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();
    } catch (_) {}
  }
}
