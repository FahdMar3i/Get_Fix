import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/enums/specialty.dart';
import 'package:get_fix/core/helper/location_helper.dart';
import 'package:latlong2/latlong.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/features/customer/home/models/category_model.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/home/view_models/customer_home_cubit/customer_home_state.dart';

class CustomerHomeCubit extends Cubit<CustomerHomeState> {
  CustomerHomeCubit() : super(CustomerHomeInitial());

  final _supabase = Supabase.instance.client;

  void fetchHomeData() async {
    emit(CustomerHomeLoading());

    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        throw Exception("User not authenticated.");
      }

      // Fetch Customer profile data from 'profiles' table
      final userData = await _supabase
          .from('profiles')
          .select('full_name, image_url')
          .eq('id', user.id)
          .maybeSingle();

      final String userName = userData?['full_name'] as String? ?? 'Customer';
      final String? userImageUrl = userData?['image_url'] as String?;

      // Use Specialty enum for home categories
      final categories = [
        CategoryModel(title: Specialty.plumber.displayName, icon: Specialty.plumber.icon),
        CategoryModel(title: Specialty.electrician.displayName, icon: Specialty.electrician.icon),
        CategoryModel(title: Specialty.cleaning.displayName, icon: Specialty.cleaning.icon),
        CategoryModel(title: Specialty.hvac.displayName, icon: Specialty.hvac.icon),
      ];

      // Fetch real Technicians
      final techniciansResponse = await _supabase.from('technicians').select('''
        id, 
        specialty, 
        rating, 
        lat, 
        lng, 
        service_price,
        about,
        years_exp,
        completed_jobs,
        response_time,
        tags,
        profiles(full_name, image_url)
      ''');

      final List<TechnicianModel> rawTechnicians = (techniciansResponse as List)
          .map((data) => TechnicianModel.fromJson(data as Map<String, dynamic>))
          .toList();

      // Get user location and calculate actual distance for each technician
      final userLocation = await LocationHelper.getCurrentLocation();
      final List<TechnicianModel> techniciansWithDistance = rawTechnicians.map((tech) {
        double dist = 0.0;
        if (userLocation != null && tech.lat != null && tech.lng != null) {
          dist = LocationHelper.calculateDistance(
            userLocation,
            LatLng(tech.lat!, tech.lng!),
          );
        }
        return tech.copyWith(distance: dist);
      }).toList();

      // Sort by distance (closest first)
      techniciansWithDistance.sort((a, b) => a.distance.compareTo(b.distance));

      emit(
        CustomerHomeLoaded(
          categories: categories,
          nearbyTechnicians: techniciansWithDistance,
          userName: userName,
          userImageUrl: userImageUrl,
        ),
      );
    } catch (e) {
      emit(CustomerHomeError(e.toString()));
    }
  }
}
