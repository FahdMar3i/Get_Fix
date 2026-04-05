import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/main_bottom_nav_bar.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_earnings_cubit/technician_earnings_cubit.dart';
import 'package:get_fix/features/home/technician_home/views/widgets/technician_earnings_screen_body.dart';

class TechnicianEarningsScreen extends StatelessWidget {
  const TechnicianEarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TechnicianEarningsCubit()..fetchEarningsData(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text("Earnings", style: AppTextStyles.title18BlackBold),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline, color: Colors.black),
              onPressed: () {},
            ),
          ],
        ),
        body: const TechnicianEarningsScreenBody(),
        bottomNavigationBar: const MainBottomNavBar(currentIndex: 2),
      ),
    );
  }
}
