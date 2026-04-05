import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/custom_app_bar.dart';
import 'package:get_fix/features/auth/customer_signup/view_models/customer_signup_cubit/customer_signup_cubit.dart';
import 'package:get_fix/features/auth/customer_signup/view_models/customer_signup_cubit/customer_signup_state.dart';
import '../widgets/customer_signup_screen_body.dart';

class CustomerSignupScreen extends StatelessWidget {
  const CustomerSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomerSignupCubit(),
      child: BlocListener<CustomerSignupCubit, CustomerSignupState>(
        listener: (context, state) {
          if (state is CustomerSignupSuccess) {
            Navigator.pushReplacementNamed(context, 'technicianHomeScreen');
          }
        },
        child: const Scaffold(
          appBar: CustomAppBar(
            shopName: "Create Account",
          ),
          body: CustomerSignupScreenBody(),
        ),
      ),
    );
  }
}
