import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/profile/view_models/customer_profile_cubit/customer_profile_cubit.dart';
import 'package:get_fix/features/customer/profile/view_models/customer_profile_cubit/customer_profile_state.dart';
import '../widgets/customer_profile_body.dart';

class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomerProfileCubit()..getProfile(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0F172A),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'My Profile',
            style: AppTextStyles.title20BlackBold.copyWith(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          actions: [
            Builder(
              builder: (ctx) => IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.edit_rounded,
                      color: AppColors.primary, size: 18),
                ),
                onPressed: () {
                  // TODO: edit profile dialog
                },
              ),
            ),
          ],
        ),
        body: BlocBuilder<CustomerProfileCubit, CustomerProfileState>(
          builder: (context, state) {
            if (state is CustomerProfileLoading) {
              return const Center(
                child:
                    CircularProgressIndicator(color: AppColors.primary),
              );
            } else if (state is CustomerProfileLoaded) {
              return CustomerProfileBody(profile: state.profile);
            } else if (state is CustomerProfileError) {
              return _buildError(context, state.message);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: FadeIn(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1F2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.error_outline_rounded,
                    size: 48, color: Colors.redAccent),
              ),
              const SizedBox(height: 20),
              Text(
                'Could not load profile',
                style: AppTextStyles.title18Black
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTextStyles.title16Grey.copyWith(fontSize: 13),
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: () =>
                    context.read<CustomerProfileCubit>().getProfile(),
                icon: const Icon(Icons.refresh_rounded,
                    color: Colors.black),
                label: Text(
                  'Try Again',
                  style: AppTextStyles.title16BlackBold,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
