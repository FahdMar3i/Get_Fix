import 'package:get_fix/core/enums/city.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/custom_drop_down_button_form_field.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:get_fix/core/widgets/custom_text_form_field_with_title.dart';
import 'package:get_fix/features/auth/customer_signup/view_models/customer_signup_cubit/customer_signup_cubit.dart';
import 'package:get_fix/features/auth/customer_signup/view_models/customer_signup_cubit/customer_signup_state.dart';
import 'customer_profile_photo_field.dart';

class CustomerSignupForm extends StatelessWidget {
  const CustomerSignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerSignupCubit, CustomerSignupState>(
      builder: (context, state) {
        final cubit = context.read<CustomerSignupCubit>();
        return Form(
          key: cubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomerProfilePhotoField(),
              SizedBox(height: SizeConfig.height * 0.035),
              CustomTextFormFieldWithTitle(
                title: "Full Name",
                labelText: "John Doe",
                prefixIcon: Icons.person_outline,
                controller: cubit.nameController,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "Phone Number",
                labelText: "+1 (555) 000-0000",
                prefixIcon: Icons.phone_outlined,
                controller: cubit.phoneController,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "Email Address",
                labelText: "john@example.com",
                prefixIcon: Icons.email_outlined,
                controller: cubit.emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomDropDownButtonFormField<City>(
                title: "City",
                hintText: "Select your city",
                prefixIcon: Icons.location_on_outlined,
                items: City.values,
                itemLabelBuilder: (city) => city.displayName,
                onChanged: cubit.updateCity,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "Password",
                labelText: "••••••••",
                isPassword: true,
                prefixIcon: Icons.lock_outline,
                controller: cubit.passwordController,
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              CustomTextFormFieldWithTitle(
                title: "Confirm Password",
                labelText: "••••••••",
                isPassword: true,
                prefixIcon: Icons.lock_reset,
                controller: cubit.confirmPasswordController,
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              // Terms and Conditions checkbox
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: cubit.isTermsAccepted,
                      activeColor: AppColors.primary,
                      onChanged: cubit.toggleTermsAcceptance,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  SizedBox(width: SizeConfig.width * 0.03),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: "By creating an account, you agree to GetFix's ",
                        style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
                        children: [
                          TextSpan(
                            text: "Terms of Service",
                            style: AppTextStyles.title16Grey.copyWith(
                              fontSize: 12,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: " and "),
                          TextSpan(
                            text: "Privacy Policy",
                            style: AppTextStyles.title16Grey.copyWith(
                              fontSize: 12,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: "."),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.height * 0.06),
              CustomElevatedButton(
                width: double.infinity,
                height: SizeConfig.height * 0.07,
                name: "Create Account",
                onPressed: () => cubit.signup(),
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.signInScreen);
                    },
                    child: Text(
                      "Log In",
                      style: AppTextStyles.title16BlackBold.copyWith(
                        color: AppColors.primary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
