import 'package:flutter/material.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/custom_drop_down_button_form_field.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:get_fix/core/widgets/custom_text_form_field_with_title.dart';
import 'package:get_fix/features/auth/technician_signup/view_models/technician_signup_cubit/technician_signup_cubit.dart';
import 'package:get_fix/core/enums/city.dart';
import 'package:get_fix/core/enums/specialty.dart';
import 'package:get_fix/features/auth/technician_signup/view_models/technician_signup_cubit/technician_signup_state.dart';
import 'id_upload_field.dart';
import 'location_picker_field.dart';
import 'profile_photo_field.dart';

class TechnicianSignupForm extends StatelessWidget {
  const TechnicianSignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianSignupCubit, TechnicianSignupState>(
      builder: (context, state) {
        final cubit = context.read<TechnicianSignupCubit>();
        return Form(
          key: cubit.formKey,
          child: Column(
            children: [
              // ─── Profile Photo ───────────────────────────────────────────
              const ProfilePhotoField(),
              SizedBox(height: SizeConfig.height * 0.035),

              // ─── Personal Info ───────────────────────────────────────────
              CustomTextFormFieldWithTitle(
                title: "FULL NAME",
                labelText: "Enter your full name",
                controller: cubit.nameController,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "PHONE NUMBER",
                labelText: "+1 (555) 000-0000",
                controller: cubit.phoneController,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "EMAIL ADDRESS",
                labelText: "name@example.com",
                controller: cubit.emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "PASSWORD",
                labelText: "••••••••",
                isPassword: true,
                controller: cubit.passwordController,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomDropDownButtonFormField<City>(
                title: "CITY",
                hintText: "Select your city",
                prefixIcon: Icons.location_city,
                items: City.values,
                itemLabelBuilder: (city) => city.displayName,
                onChanged: cubit.updateCity,
              ),
              SizedBox(height: SizeConfig.height * 0.025),

              // ─── Specialty ───────────────────────────────────────────────
              CustomDropDownButtonFormField<Specialty>(
                title: "SPECIALTY",
                hintText: "Select specialty",
                prefixIcon: Icons.build_circle_outlined,
                items: Specialty.values,
                itemLabelBuilder: (specialty) => specialty.displayName,
                onChanged: cubit.updateSpecialty,
              ),
              SizedBox(height: SizeConfig.height * 0.025),

              // ─── National ID ─────────────────────────────────────────────
              CustomTextFormFieldWithTitle(
                title: "NATIONAL ID NUMBER",
                labelText: "Enter ID number",
                controller: cubit.nationalIdController,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "SERVICE PRICE (EGP)",
                labelText: "e.g. 150",
                controller: cubit.priceController,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "YEARS OF EXPERIENCE",
                labelText: "e.g. 5",
                controller: cubit.yearsExpController,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "ABOUT YOU",
                labelText: "Write a short bio about your skills and experience...",
                controller: cubit.aboutController,
                maxLines: 4,
              ),
              SizedBox(height: SizeConfig.height * 0.04),
              IdUploadField(
                image: cubit.nationalIdImage,
                onTap: () => cubit.pickIdImage(),
              ),
              SizedBox(height: SizeConfig.height * 0.04),

              // ─── Location ────────────────────────────────────────────────
              const LocationPickerField(),
              SizedBox(height: SizeConfig.height * 0.05),

              // ─── Register Button ─────────────────────────────────────────
              CustomElevatedButton(
                width: double.infinity,
                height: SizeConfig.height * 0.07,
                name: "Register as Technician",
                onPressed: () => cubit.register(),
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: AppTextStyles.title16BlackBold.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.signInScreen);
                    },
                    child: Text(
                      "Log In",
                      style: AppTextStyles.title16BlackBold.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.height * 0.04),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "By registering, you agree to our Terms of Service and Privacy Policy. GetFix ensures your data is stored securely and used only for verification purposes.",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title16Grey.copyWith(fontSize: 10),
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.02),
            ],
          ),
        );
      },
    );
  }
}
