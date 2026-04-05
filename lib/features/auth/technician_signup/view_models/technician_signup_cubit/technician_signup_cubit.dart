import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:get_fix/core/helper/pick_image.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/core/enums/user_role.dart';
import 'package:get_fix/core/enums/city.dart';
import 'package:get_fix/core/enums/specialty.dart';
import 'technician_signup_state.dart';

import 'package:get_fix/core/notifications/fcm_notification.dart';

class TechnicianSignupCubit extends Cubit<TechnicianSignupState> {
  TechnicianSignupCubit() : super(TechnicianSignupInitial());

  final _supabase = Supabase.instance.client;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController yearsExpController = TextEditingController();
  final TextEditingController aboutController = TextEditingController();

  Specialty? selectedSpecialty;
  City? selectedCity;
  File? nationalIdImage;
  File? profilePhoto;
  double? selectedLat;
  double? selectedLng;
  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(TechnicianSignupPasswordVisibilityChanged(isPasswordVisible));
  }

  void updateSpecialty(Specialty? value) {
    selectedSpecialty = value;
  }

  void updateCity(City? value) {
    selectedCity = value;
  }

  Future<void> pickProfilePhoto() async {
    final image = await pickImage(source: ImageSource.gallery);
    if (image != null) {
      profilePhoto = image;
      emit(TechnicianSignupProfilePhotoPicked(image));
    }
  }

  Future<void> pickIdImage() async {
    final image = await pickImage(source: ImageSource.gallery);
    if (image != null) {
      nationalIdImage = image;
      emit(TechnicianSignupImagePicked(image));
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        CustomQuickAlert.error(
          title: "Location Disabled",
          message: "Please enable location services on your device.",
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          CustomQuickAlert.error(
            title: "Permission Denied",
            message: "Location permission is required to use this feature.",
          );
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        CustomQuickAlert.error(
          title: "Permission Denied",
          message:
              "Location permission is permanently denied. Please enable it in settings.",
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setLocation(position.latitude, position.longitude);
    } catch (e) {
      CustomQuickAlert.error(
        title: "Location Error",
        message: "Could not get your location. Please try again.",
      );
    }
  }

  void setLocation(double lat, double lng) {
    selectedLat = lat;
    selectedLng = lng;
    emit(TechnicianSignupLocationSelected(lat, lng));
  }

  Future<void> register() async {
    if (!formKey.currentState!.validate()) return;

    if (profilePhoto == null) {
      CustomQuickAlert.error(
        title: "Missing Photo",
        message: "Please upload your profile photo.",
      );
      return;
    }

    if (nationalIdImage == null) {
      CustomQuickAlert.error(
        title: "Missing ID",
        message: "Please upload your National ID image to proceed.",
      );
      return;
    }

    if (selectedSpecialty == null) {
      CustomQuickAlert.error(
        title: "Missing Specialty",
        message: "Please select your area of specialty.",
      );
      return;
    }

    if (selectedCity == null) {
      CustomQuickAlert.error(
        title: "Missing City",
        message: "Please select your city.",
      );
      return;
    }

    if (selectedLat == null || selectedLng == null) {
      CustomQuickAlert.error(
        title: "Missing Location",
        message: "Please select your location on the map.",
      );
      return;
    }

    CustomQuickAlert.loading();
    emit(TechnicianSignupLoading());

    try {
      // Step 1: Create user in Supabase Auth
      final authResponse = await _supabase.auth.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        data: {'role': UserRole.technician.name},
      );

      final user = authResponse.user;
      if (user == null) {
        throw Exception("Authentication failed. Please try again.");
      }

      final userId = user.id;

      // Step 2: Upload profile photo to Supabase Storage
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final profileFileName = 'profile_photos/${userId}_$timestamp.jpg';

      await _supabase.storage
          .from('profile-photos')
          .upload(
            profileFileName,
            profilePhoto!,
            fileOptions: const FileOptions(upsert: true),
          );

      final profilePhotoUrl = _supabase.storage
          .from('profile-photos')
          .getPublicUrl(profileFileName);

      // Step 3: Insert into `profiles` public table with image_url, role and phone
      await _supabase.from('profiles').insert({
        'id': userId,
        'full_name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        'image_url': profilePhotoUrl,
        'role': UserRole.technician.name,
      });

      // Step 4: Save FCM Token
      await NotificationsHelper().saveUserToken(userId);

      // Step 5: Upload National ID image to Supabase Storage
      final fileName = 'national_ids/${userId}_$timestamp.jpg';

      await _supabase.storage
          .from('technician-documents')
          .upload(
            fileName,
            nationalIdImage!,
            fileOptions: const FileOptions(upsert: true),
          );

      final nationalIdImageUrl = _supabase.storage
          .from('technician-documents')
          .getPublicUrl(fileName);

      // Step 6: Insert into `technicians` table
      await _supabase.from('technicians').insert({
        'id': userId,
        'specialty': selectedSpecialty!.name,
        'national_id': nationalIdController.text.trim(),
        'national_id_image': nationalIdImageUrl,
        'rating': 0,
        'completed_jobs': 0,
        'is_online': true,
        'lat': selectedLat,
        'lng': selectedLng,
        'service_price': double.tryParse(priceController.text.trim()) ?? 0,
        'years_exp': int.tryParse(yearsExpController.text.trim()) ?? 0,
        'about': aboutController.text.trim(),
        'response_time': '30m', // Default
        'tags': [], // Default empty array
      });

      CustomQuickAlert.dismiss();
      CustomQuickAlert.success(
        title: "Registration Successful! 🎉",
        message:
            "Your account is under review. We'll notify you once approved.",
      );
      emit(
        TechnicianSignupSuccess(
          "Registration Successful! Your account is under review.",
        ),
      );
    } on AuthException catch (e) {
      CustomQuickAlert.dismiss();
      CustomQuickAlert.error(title: "Authentication Error", message: e.message);
      emit(TechnicianSignupFailure(e.message));
    } on StorageException catch (e) {
      CustomQuickAlert.dismiss();
      CustomQuickAlert.error(
        title: "Upload Failed",
        message: "Could not upload image: ${e.message}",
      );
      emit(TechnicianSignupFailure("Storage Error: ${e.message}"));
    } catch (e) {
      CustomQuickAlert.dismiss();
      CustomQuickAlert.error(
        title: "Registration Failed",
        message: e.toString(),
      );
      emit(TechnicianSignupFailure(e.toString()));
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    nationalIdController.dispose();
    priceController.dispose();
    yearsExpController.dispose();
    aboutController.dispose();
    return super.close();
  }
}
