import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:get_fix/core/helper/location_helper.dart';
import 'package:get_fix/core/enums/specialty.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/home/view_models/category_technicians_cubit/category_technicians_state.dart';

class CategoryTechniciansCubit extends Cubit<CategoryTechniciansState> {
  CategoryTechniciansCubit() : super(CategoryTechniciansInitial());

  final _supabase = Supabase.instance.client;

  Future<void> fetchCategoryTechnicians(String specialty) async {
    emit(CategoryTechniciansLoading());
    try {
      // 1. Get User Location
      final userLocation = await LocationHelper.getCurrentLocation();

      // 2. Fetch Technicians from Supabase by Specialty
      // Normalize the specialty string to match the technical identifier in the DB
      final normalizedSpecialty = Specialty.fromString(specialty)?.name ?? specialty;

      final response = await _supabase.from('technicians').select('''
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
      ''').eq('specialty', normalizedSpecialty);

      final List<TechnicianModel> rawTechnicians = (response as List)
          .map((data) => TechnicianModel.fromJson(data as Map<String, dynamic>))
          .toList();

      // 3. Calculate distance and Sort
      List<TechnicianModel> techniciansWithDistance = [];
      
      for (var tech in rawTechnicians) {
        double dist = 0.0;
        if (userLocation != null && tech.lat != null && tech.lng != null) {
          dist = LocationHelper.calculateDistance(
            userLocation,
            LatLng(tech.lat!, tech.lng!),
          );
        }
        techniciansWithDistance.add(tech.copyWith(distance: dist));
      }

      // Sort by distance (closest first)
      techniciansWithDistance.sort((a, b) => a.distance.compareTo(b.distance));

      emit(CategoryTechniciansLoaded(techniciansWithDistance));
    } catch (e) {
      emit(CategoryTechniciansError(e.toString()));
    }
  }
}
