import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/custom_app_bar.dart';
import 'package:get_fix/features/auth/technician_signup/view_models/technician_signup_cubit/technician_signup_cubit.dart';
import 'package:get_fix/features/auth/technician_signup/view_models/technician_signup_cubit/technician_signup_state.dart';
import '../widgets/technician_signup_screen_body.dart';

class TechnicianSignupScreen extends StatelessWidget {
  const TechnicianSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TechnicianSignupCubit(),
      child: BlocListener<TechnicianSignupCubit, TechnicianSignupState>(
        listener: (context, state) {
          if (state is TechnicianSignupSuccess) {
            Navigator.pushReplacementNamed(context, 'technicianHomeScreen');
          }
        },
        child: const Scaffold(
          appBar: CustomAppBar(shopName: "Technician Sign Up"),
          body: TechnicianSignupScreenBody(),
        ),
      ),
    );
  }
}
