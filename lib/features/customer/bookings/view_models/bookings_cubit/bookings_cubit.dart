import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/features/customer/bookings/models/booking_model.dart';
import 'package:get_fix/features/customer/bookings/view_models/bookings_cubit/bookings_state.dart';

class BookingsCubit extends Cubit<BookingsState> {
  BookingsCubit() : super(BookingsInitial());

  final _supabase = Supabase.instance.client;
  StreamSubscription? _bookingsSubscription;

  @override
  Future<void> close() {
    _bookingsSubscription?.cancel();
    return super.close();
  }

  void listenToBookings() {
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    _bookingsSubscription?.cancel();
    
    // Initial fetch
    fetchBookings();

    // Listen for real-time changes
    _bookingsSubscription = _supabase
        .from('service_requests')
        .stream(primaryKey: ['id'])
        .eq('customer_id', user.id)
        .listen((events) {
          // When any change happens, re-fetch with joins to get latest data
          fetchBookings(showLoading: false);
        });
  }

  Future<void> fetchBookings({bool showLoading = true}) async {
    if (showLoading) emit(BookingsLoading());
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        throw Exception("User not logged in");
      }

      // Fetch service requests for this customer
      // Joining with profiles (technician) and technicians
      final response = await _supabase
          .from('service_requests')
          .select('''
            *,
            profiles:technician_id(
              full_name,
              image_url,
              technicians(specialty)
            )
          ''')
          .eq('customer_id', user.id)
          .order('created_at', ascending: false);

      final List<Map<String, dynamic>> rawData = (response as List).cast<Map<String, dynamic>>();

      final List<BookingModel> allBookings = rawData.map((json) {
        // Flatten the specialty from nested join if needed
        return BookingModel.fromJson(json);
      }).toList();

      emit(BookingsLoaded(allBookings));
    } catch (e) {
      emit(BookingsError(e.toString()));
    }
  }
}
