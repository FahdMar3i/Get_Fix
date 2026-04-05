import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/main_bottom_nav_bar.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_profile_cubit/technician_profile_cubit.dart';
import '../widgets/technician_profile_screen_body.dart';

class TechnicianProfileScreen extends StatelessWidget {
  const TechnicianProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TechnicianProfileCubit()..fetchTechnicianProfile(),
      child: const Scaffold(
        body: TechnicianProfileScreenBody(),
        bottomNavigationBar: const MainBottomNavBar(currentIndex: 3),
      ),
    );
  }
}
