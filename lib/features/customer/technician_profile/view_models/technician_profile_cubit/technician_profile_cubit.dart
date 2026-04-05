import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/features/customer/technician_profile/models/review_model.dart';
import 'technician_profile_state.dart';

class TechnicianProfileCubit extends Cubit<TechnicianProfileState> {
  TechnicianProfileCubit() : super(TechnicianProfileInitial());

  final _supabase = Supabase.instance.client;

  Future<void> fetchTechnicianReviews(String technicianId) async {
    emit(TechnicianProfileLoading());
    try {
      print('Fetching reviews for technicianId: $technicianId');
      
      // 1. Fetch reviews
      final reviewsResponse = await _supabase
          .from('reviews')
          .select('*')
          .eq('technician_id', technicianId)
          .order('created_at', ascending: false);

      final List<dynamic> reviewsData = reviewsResponse as List;
      if (reviewsData.isEmpty) {
        emit(TechnicianProfileLoaded(
          reviews: [],
          reviewsCount: 0,
          averageRating: 0.0,
        ));
        return;
      }

      // 2. Fetch profiles for these reviews manually to avoid join issues if FK is missing
      final List<String> customerIds = reviewsData
          .map((r) => r['customer_id'] as String)
          .where((id) => id.isNotEmpty)
          .toSet()
          .toList();

      final profilesResponse = await _supabase
          .from('profiles')
          .select('id, full_name, image_url')
          .inFilter('id', customerIds);

      final Map<String, dynamic> profilesMap = {
        for (var p in (profilesResponse as List)) p['id'] as String: p
      };

      // 3. Map everything together
      final List<ReviewModel> reviews = reviewsData.map((reviewItem) {
        final customerId = reviewItem['customer_id'] as String;
        final profile = profilesMap[customerId];
        
        // Inject profile data into the review map so ReviewModel.fromMap works
        final Map<String, dynamic> combinedData = Map<String, dynamic>.from(reviewItem);
        combinedData['profiles'] = profile;
        
        return ReviewModel.fromMap(combinedData);
      }).toList();

      int count = reviews.length;
      double avg = reviews.map((r) => r.rating).reduce((a, b) => a + b) / count;

      emit(TechnicianProfileLoaded(
        reviews: reviews,
        reviewsCount: count,
        averageRating: avg,
      ));
    } catch (e) {
      print('Error in fetchTechnicianReviews: $e');
      emit(TechnicianProfileError(e.toString()));
    }
  }
}
