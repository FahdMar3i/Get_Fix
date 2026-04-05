import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import '../widgets/technician_home_screen_body.dart';
import 'package:get_fix/core/widgets/main_bottom_nav_bar.dart';

class TechnicianHomeScreen extends StatelessWidget {
  const TechnicianHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TechnicianHomeCubit()..initHome(),
      child: const Scaffold(
        body: TechnicianHomeScreenBody(),
        bottomNavigationBar: MainBottomNavBar(currentIndex: 0),
      ),
    );
  }
}
