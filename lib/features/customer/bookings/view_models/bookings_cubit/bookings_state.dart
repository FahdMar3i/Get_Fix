import 'package:get_fix/features/customer/bookings/models/booking_model.dart';

abstract class BookingsState {}

class BookingsInitial extends BookingsState {}

class BookingsLoading extends BookingsState {}

class BookingsLoaded extends BookingsState {
  final List<BookingModel> allBookings;
  BookingsLoaded(this.allBookings);
}

class BookingsError extends BookingsState {
  final String message;
  BookingsError(this.message);
}
