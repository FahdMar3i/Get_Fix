import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'rate_technician_state.dart';

class RateTechnicianCubit extends Cubit<RateTechnicianState> {
  RateTechnicianCubit() : super(const RateTechnicianInitial());

  final _supabase = Supabase.instance.client;

  /// Submits the rating:
  /// 1. Inserts a row into `reviews`
  /// 2. Recalculates and updates `technicians.rating` (average of all reviews)
  Future<void> submitRating({
    required String requestId,
    required String technicianId,
    required int rating,
    String? comment,
    List<String> tags = const [],
  }) async {
    emit(const RateTechnicianLoading());

    try {
      final customerId = _supabase.auth.currentUser?.id;
      if (customerId == null) {
        emit(const RateTechnicianError('You must be logged in to rate.'));
        return;
      }

      // Build the full comment by prefixing selected tags
      final fullComment = [
        if (tags.isNotEmpty) tags.join(', '),
        if (comment != null && comment.trim().isNotEmpty) comment.trim(),
      ].join(' • ');

      // 1. Insert review row
      await _supabase.from('reviews').insert({
        'request_id': requestId,
        'customer_id': customerId,
        'technician_id': technicianId,
        'rating': rating,
        'comment': fullComment.isEmpty ? null : fullComment,
      });

      // 2. Recalculate technician's average rating
      final reviewsResponse = await _supabase
          .from('reviews')
          .select('rating')
          .eq('technician_id', technicianId);

      final reviews = reviewsResponse as List<dynamic>;
      if (reviews.isNotEmpty) {
        final avg = reviews
                .map((r) => (r['rating'] as num).toDouble())
                .reduce((a, b) => a + b) /
            reviews.length;

        await _supabase
            .from('technicians')
            .update({'rating': double.parse(avg.toStringAsFixed(1))})
            .eq('id', technicianId);
      }

      emit(const RateTechnicianSuccess());
    } catch (e) {
      emit(RateTechnicianError(e.toString()));
    }
  }
}
