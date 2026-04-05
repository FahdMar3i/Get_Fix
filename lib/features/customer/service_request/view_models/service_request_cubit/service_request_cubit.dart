import 'dart:io';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/di/dependancy_injection.dart';
import 'package:get_fix/core/network/supabase/storage/upload_file.dart';
import 'package:get_fix/features/customer/service_request/models/service_request_model.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_fix/core/notifications/fcm_notification.dart';

class ServiceRequestCubit extends Cubit<ServiceRequestState> {
  final String? technicianId;
  ServiceRequestCubit({this.technicianId}) : super(ServiceRequestInitial());

  final List<String> _selectedPhotos = [];
  bool _requestSpecific = true;
  bool _sendToAll = false;
  final ImagePicker _picker = ImagePicker();

  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  void emitCurrentState() {
    emit(ServiceRequestUpdated(
      selectedPhotos: List.from(_selectedPhotos),
      requestSpecific: _requestSpecific,
      sendToAll: _sendToAll,
    ));
  }

  Future<void> pickImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        _selectedPhotos.addAll(images.map((image) => image.path));
        emitCurrentState();
      }
    } catch (e) {
      CustomQuickAlert.error(
        title: "Error",
        message: "Failed to pick images: $e",
      );
    }
  }

  void removePhoto(int index) {
    _selectedPhotos.removeAt(index);
    emitCurrentState();
  }

  void toggleRequestSpecific(bool value) {
    _requestSpecific = value;
    _sendToAll = !value;
    emitCurrentState();
  }

  void toggleSendToAll(bool value) {
    _sendToAll = value;
    _requestSpecific = !value;
    emitCurrentState();
  }

  Future<Position?> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }

    if (permission == LocationPermission.deniedForever) return null;

    return await Geolocator.getCurrentPosition();
  }

  Future<List<String>> _uploadPhotos() async {
    List<String> uploadedUrls = [];
    for (String path in _selectedPhotos) {
      final url = await uploadFileToSupabaseStorage(
        file: File(path),
        pucketName: 'service_requests_images',
      );
      if (url != null) uploadedUrls.add(url);
    }
    return uploadedUrls;
  }

  void submitRequest() async {
    if (descriptionController.text.isEmpty) {
      CustomQuickAlert.error(title: "Error", message: "Please describe the issue.");
      return;
    }
    if (priceController.text.isEmpty) {
      CustomQuickAlert.error(title: "Error", message: "Please enter your price offer.");
      return;
    }

    emit(ServiceRequestSubmitting());
    CustomQuickAlert.loading();

    try {
      final userId = getIt<SupabaseClient>().auth.currentUser?.id;
      if (userId == null) throw Exception("User not logged in");

      // 1. Get Location
      final location = await _getCurrentLocation();

      // 2. Upload Photos
      final photoUrls = await _uploadPhotos(); 

      // 3. Prepare Model
      final request = ServiceRequestModel(
        customerId: userId,
        technicianId: _requestSpecific ? technicianId : null,
        description: descriptionController.text,
        priceOffer: double.tryParse(priceController.text) ?? 0.0,
        photos: photoUrls,
        status: 'pending',
        isGlobal: _sendToAll,
        lat: location?.latitude,
        lng: location?.longitude,
      );

      // 4. Insert to Supabase and get the new requestId
      final response = await getIt<SupabaseClient>()
          .from('service_requests')
          .insert(request.toJson())
          .select()
          .single();

      final requestId = response['id'];

      // 5. Notify Technician if it's a specific request
      if (_requestSpecific && technicianId != null) {
        await NotificationsHelper().sendNotificationToUser(
          technicianId!,
          title: "New Service Request! 🛠️",
          body: "A customer has sent you a new service request. Check it out now!",
          type: "service_request",
        );
      }

      CustomQuickAlert.dismiss();
      CustomQuickAlert.success(
        title: "Success",
        message: "Your request has been sent successfully!",
      );
      
      emit(ServiceRequestSuccess(requestId, isGlobal: _sendToAll));
    } catch (e) {
      CustomQuickAlert.dismiss();
      CustomQuickAlert.error(
        title: "Error",
        message: e.toString(),
      );
      emit(ServiceRequestError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    descriptionController.dispose();
    priceController.dispose();
    return super.close();
  }
}
