import 'dart:io';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/auth/customer_signup/view_models/customer_signup_cubit/customer_signup_cubit.dart';
import 'package:get_fix/features/auth/customer_signup/view_models/customer_signup_cubit/customer_signup_state.dart';

class CustomerProfilePhotoField extends StatelessWidget {
  const CustomerProfilePhotoField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerSignupCubit, CustomerSignupState>(
      buildWhen: (prev, curr) =>
          curr is CustomerSignupProfilePhotoPicked ||
          curr is CustomerSignupInitial,
      builder: (context, state) {
        final cubit = context.read<CustomerSignupCubit>();
        final File? photo = cubit.profilePhoto;

        return FadeInDown(
          duration: const Duration(milliseconds: 600),
          child: Center(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    // Avatar circle
                    Container(
                      width: SizeConfig.width * 0.28,
                      height: SizeConfig.width * 0.28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: photo == null
                            ? LinearGradient(
                                colors: [
                                  AppColors.primary.withOpacity(0.15),
                                  AppColors.primary.withOpacity(0.05),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.3),
                          width: 2.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.12),
                            blurRadius: 20,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: photo != null
                            ? Image.file(photo, fit: BoxFit.cover)
                            : Icon(
                                Icons.person_outline_rounded,
                                size: SizeConfig.width * 0.12,
                                color: AppColors.primary.withOpacity(0.6),
                              ),
                      ),
                    ),
                    // Edit button
                    GestureDetector(
                      onTap: () => cubit.pickProfilePhoto(),
                      child: Container(
                        width: SizeConfig.width * 0.09,
                        height: SizeConfig.width * 0.09,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.35),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          color: Colors.white,
                          size: SizeConfig.width * 0.045,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: SizeConfig.height * 0.012),
                Text(
                  photo != null ? "Photo Selected ✓" : "Upload Profile Photo",
                  style: AppTextStyles.title16BlackBold.copyWith(
                    fontSize: 13,
                    color: photo != null
                        ? Colors.green.shade600
                        : AppColors.textSecondary,
                    fontWeight:
                        photo != null ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
