import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/custom_app_bar.dart';
import 'package:get_fix/features/auth/login/view_models/login_cubit/login_cubit.dart';
import 'package:get_fix/features/auth/login/view_models/login_cubit/login_state.dart';
import '../widgets/login_screen_body.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            Navigator.pushReplacementNamed(context, 'technicianHomeScreen');
          }
        },
        child: const Scaffold(
          appBar: CustomAppBar(shopName: "GetFix"),
          body: LoginScreenBody(),
        ),
      ),
    );
  }
}
