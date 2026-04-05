import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get_fix/core/enums/user_role.dart';
import 'login_state.dart';

import 'package:get_fix/core/notifications/fcm_notification.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(LoginPasswordVisibilityChanged(isPasswordVisible));
  }

  final _supabase = Supabase.instance.client;

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      CustomQuickAlert.loading();
      emit(LoginLoading());
      
      try {
        // Step 1: Sign in with Supabase Auth
        final authResponse = await _supabase.auth.signInWithPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        final user = authResponse.user;
        if (user == null) {
          throw Exception("Login failed. Please check your credentials.");
        }

        // Step 2: Fetch the user's role from public.profiles table
        final userData = await _supabase
            .from('profiles')
            .select('role')
            .eq('id', user.id)
            .maybeSingle();

        UserRole role = UserRole.customer; // Default fallback
        if (userData != null && userData['role'] != null) {
          role = UserRole.fromString(userData['role'] as String);
        }

        // Step 3: Save FCM Token
        await NotificationsHelper().saveUserToken(user.id);

        CustomQuickAlert.dismiss();
        CustomQuickAlert.success(
          title: "Success",
          message: "Welcome back!",
        );
        emit(LoginSuccess("Login Successful!", role));

      } on AuthException catch (e) {
        CustomQuickAlert.dismiss();
        CustomQuickAlert.error(
          title: "Login Error",
          message: e.message,
        );
        emit(LoginFailure("Login Failed: ${e.message}"));
      } catch (e) {
        CustomQuickAlert.dismiss();
        CustomQuickAlert.error(
          title: "Error",
          message: e.toString(),
        );
        emit(LoginFailure("Login Failed: ${e.toString()}"));
      }
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
