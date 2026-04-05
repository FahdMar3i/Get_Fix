import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:latlong2/latlong.dart';
import 'package:get_fix/core/helper/location_helper.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'request_status_state.dart';

class RequestStatusCubit extends Cubit<RequestStatusState> {
  final String requestId;
  RequestStatusCubit({required this.requestId})
    : super(
        RequestStatusLoading(
          RequestDetailsModel(
            serviceName: "Loading...",
            serviceCategory: "Repair Service",
            basePrice: "...",
            priceDescription: "Fetching details",
          ),
        ),
      );

  final _supabase = Supabase.instance.client;
  StreamSubscription? _subscription;
  Timer? _searchTimer;
  int _secondsRemaining = 120;
  List<RequestDetailsModel> _nearbyPros = [];

  void listenToRequest() {
    _subscription = _supabase
        .from('service_requests')
        .stream(primaryKey: ['id'])
        .eq('id', requestId)
        .listen((data) async {
          if (data.isNotEmpty) {
            final request = data.first;
            final status = request['status'];
            final techId = request['technician_id'];

            // 1. If tech is assigned (regardless of being pending/accepted/in_progress)
            if (techId != null) {
              _stopTimer();
              await _fetchTechnicianAndAssign(request, techId);
            } 
            // 2. If still searching
            else if (status == 'searching' || status == 'pending') {
              _startSearchTimer(request);
            } 
            // 3. If finished or cancelled
            else if (status == 'rejected' || status == 'cancelled') {
              _stopTimer();
              emit(
                RequestStatusCancelled(RequestDetailsModel.fromMap(request)),
              );
            }
          }
        });
  }

  void _startSearchTimer(Map<String, dynamic> request) {
    if (_searchTimer != null) return;

    // Initial fetch of pros
    _fetchNearbyTechnicians();

    _searchTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        emit(
          RequestStatusSearching(
            RequestDetailsModel.fromMap(request),
            remainingSeconds: _secondsRemaining,
            nearbyPros: _nearbyPros,
          ),
        );
      } else {
        _stopTimer();
      }
    });
  }

  void _stopTimer() {
    _searchTimer?.cancel();
    _searchTimer = null;
  }

  Future<void> _fetchNearbyTechnicians() async {
    try {
      // 1. Get User Location
      final userLocation = await LocationHelper.getCurrentLocation();

      // 2. Fetch Pros
      final response = await _supabase
          .from('technicians')
          .select('*, profiles(*)')
          .order('rating', ascending: false)
          .limit(10); // Fetch more to filter/sort better

      final List<dynamic> data = response as List<dynamic>;
      List<RequestDetailsModel> unsortedPros = data.map((item) {
        final techMap = item as Map<String, dynamic>;
        final userMap = techMap['profiles'] as Map<String, dynamic>;

        return RequestDetailsModel.fromMap(
          {},
          techUserMap: userMap,
          techDetailsMap: techMap,
        );
      }).toList();

      // 3. Calculate distances
      List<RequestDetailsModel> prosWithDistance = [];
      for (var pro in unsortedPros) {
        double dist = 0.0;
        if (userLocation != null && pro.lat != null && pro.lng != null) {
          dist = LocationHelper.calculateDistance(
            userLocation,
            LatLng(pro.lat!, pro.lng!),
          );
        }
        prosWithDistance.add(pro.copyWith(distanceInKm: dist));
      }

      // 4. Sort by distance (nearest first)
      prosWithDistance.sort((a, b) => (a.distanceInKm ?? 0).compareTo(b.distanceInKm ?? 0));
      
      _nearbyPros = prosWithDistance;

      if (state is RequestStatusSearching) {
        final s = state as RequestStatusSearching;
        emit(
          RequestStatusSearching(
            s.details,
            remainingSeconds: s.remainingSeconds,
            nearbyPros: _nearbyPros,
          ),
        );
      }
    } catch (e) {
      debugPrint("Error fetching nearby pros: $e");
    }
  }

  Future<void> _fetchTechnicianAndAssign(
    Map<String, dynamic> request,
    String techId,
  ) async {
    try {
      final techUser = await _supabase
          .from('profiles')
          .select()
          .eq('id', techId)
          .single();
      final techDetails = await _supabase
          .from('technicians')
          .select()
          .eq('id', techId)
          .single();

      final details = RequestDetailsModel.fromMap(
        request,
        techUserMap: techUser,
        techDetailsMap: techDetails,
      );
      emit(RequestStatusAssigned(details));
    } catch (e) {
      emit(RequestStatusSearching(RequestDetailsModel.fromMap(request)));
    }
  }

  void cancelRequest() async {
    CustomQuickAlert.loading();
    try {
      await _supabase
          .from('service_requests')
          .update({'status': 'rejected'})
          .eq('id', requestId);
      CustomQuickAlert.dismiss();
      CustomQuickAlert.success(
        title: "Cancelled",
        message: "Your request has been cancelled.",
      );
    } catch (e) {
      CustomQuickAlert.dismiss();
      CustomQuickAlert.error(
        title: "Error",
        message: "Failed to cancel request",
      );
    }
  }

  Future<void> assignTechnician(String technicianId) async {
    try {
      // 1. Update DB - Stream listener will handle state update automatically
      await _supabase
          .from('service_requests')
          .update({
            'status': 'pending', 
            'technician_id': technicianId
          })
          .eq('id', requestId);

      debugPrint("Technician $technicianId assigned to request $requestId");
    } catch (e) {
      debugPrint("Error assigning technician: $e");
      CustomQuickAlert.error(title: "Booking Error", message: "Failed to assign technician: ${e.toString()}");
      rethrow; // Rethrow to let the UI catch it too
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    _stopTimer();
    return super.close();
  }
}
