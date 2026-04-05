import 'package:get_fix/core/enums/user_role.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:get_fix/core/widgets/custom_text_button.dart';
import 'package:get_fix/core/widgets/custom_text_form_field_with_title.dart';
import 'package:get_fix/features/auth/login/view_models/login_cubit/login_cubit.dart';
import 'package:get_fix/features/auth/login/view_models/login_cubit/login_state.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          if (state.role == UserRole.technician) {
            Navigator.pushNamedAndRemoveUntil(
                context, RouteNames.technicianHomeScreen, (route) => false);
          } else {
            Navigator.pushNamedAndRemoveUntil(
                context, RouteNames.customerHomeScreen, (route) => false);
          }
        }
      },
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();
        return Form(
          key: cubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: const Duration(milliseconds: 100),
                child: CustomTextFormFieldWithTitle(
                  title: "Email / Phone",
                  labelText: "Enter your email or phone",
                  controller: cubit.emailController,
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: const Duration(milliseconds: 300),
                child: CustomTextFormFieldWithTitle(
                  title: "Password",
                  labelText: "Enter your password",
                  isPassword: true,
                  controller: cubit.passwordController,
                ),
              ),
              FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: const Duration(milliseconds: 500),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: CustomTextButton(
                    onPressed: () {
                      // Navigate to Forgot Password
                    },
                    title: "Forgot Password?",
                    style: AppTextStyles.title16BlackBold.copyWith(
                      color: AppColors.primary,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.04),
              FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: const Duration(milliseconds: 700),
                child: CustomElevatedButton(
                  width: double.infinity,
                  height: SizeConfig.height * 0.07,
                  name: "Login",
                  onPressed: () => cubit.login(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
