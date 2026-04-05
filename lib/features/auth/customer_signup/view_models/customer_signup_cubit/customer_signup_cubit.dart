import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get_fix/core/helper/pick_image.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:get_fix/core/enums/city.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/core/enums/user_role.dart';
import 'customer_signup_state.dart';

import 'package:get_fix/core/notifications/fcm_notification.dart';

class CustomerSignupCubit extends Cubit<CustomerSignupState> {
  CustomerSignupCubit() : super(CustomerSignupInitial());

  final _supabase = Supabase.instance.client;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  File? profilePhoto;
  City? selectedCity;
  bool isPasswordVisible = false;
  bool isTermsAccepted = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(CustomerSignupPasswordVisibilityChanged(isPasswordVisible));
  }

  void toggleTermsAcceptance(bool? value) {
    isTermsAccepted = value ?? false;
    emit(CustomerSignupTermsAcceptedChanged(isTermsAccepted));
  }

  void updateCity(City? value) {
    selectedCity = value;
  }

  Future<void> pickProfilePhoto() async {
    final image = await pickImage(source: ImageSource.gallery);
    if (image != null) {
      profilePhoto = image;
      emit(CustomerSignupProfilePhotoPicked(image));
    }
  }

  Future<void> signup() async {
    if (formKey.currentState!.validate()) {
      if (!isTermsAccepted) {
        CustomQuickAlert.warning(
          title: "Terms & Conditions",
          message: "Please accept our Terms and Privacy Policy to continue.",
        );
        return;
      }

      if (passwordController.text != confirmPasswordController.text) {
        CustomQuickAlert.error(
          title: "Password Mismatch",
          message: "Passwords do not match. Please check and try again.",
        );
        return;
      }

      if (selectedCity == null) {
        CustomQuickAlert.error(
          title: "Missing City",
          message: "Please select your city to continue.",
        );
        return;
      }

      CustomQuickAlert.loading();
      emit(CustomerSignupLoading());
      
      try {
        // Step 1: Create user in Supabase Auth
        final authResponse = await _supabase.auth.signUp(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          data: {'role': UserRole.customer.name},
        );

        final user = authResponse.user;
        if (user == null) {
          throw Exception("Authentication failed. Please try again.");
        }

        final userId = user.id;

        String? profilePhotoUrl;
        if (profilePhoto != null) {
          final timestamp = DateTime.now().millisecondsSinceEpoch;
          final profileFileName = 'profile_photos/${userId}_$timestamp.jpg';

          await _supabase.storage
              .from('profile-photos')
              .upload(profileFileName, profilePhoto!, fileOptions: const FileOptions(upsert: true));

          profilePhotoUrl = _supabase.storage
              .from('profile-photos')
              .getPublicUrl(profileFileName);
        }

        // Step 2: Insert into `profiles` public table 
        // This makes sure both technicians and customers have a base profile
        await _supabase.from('profiles').insert({
          'id': userId,
          'full_name': nameController.text.trim(),
          'email': emailController.text.trim(),
          'image_url': profilePhotoUrl,
          'role': UserRole.customer.name,
        });

        // Step 3: Save FCM Token
        await NotificationsHelper().saveUserToken(userId);

        // Step 4: Insert into `customers` table
        await _supabase.from('customers').insert({
          'id': userId,
          'phone': phoneController.text.trim(),
          'city': selectedCity!.name,
          'created_at': DateTime.now().toIso8601String(),
        });

        CustomQuickAlert.dismiss();
        CustomQuickAlert.success(
          title: "Account Created! 🎉",
          message: "Your customer account has been set up successfully.",
        );
        emit(CustomerSignupSuccess("Account created successfully!"));

      } on AuthException catch (e) {
        CustomQuickAlert.dismiss();
        CustomQuickAlert.error(
          title: "Registration Error",
          message: e.message,
        );
        emit(CustomerSignupFailure("Signup Failed: ${e.message}"));
      } catch (e) {
        CustomQuickAlert.dismiss();
        CustomQuickAlert.error(
          title: "Registration Error",
          message: e.toString(),
        );
        emit(CustomerSignupFailure("Signup Failed: ${e.toString()}"));
      }
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
