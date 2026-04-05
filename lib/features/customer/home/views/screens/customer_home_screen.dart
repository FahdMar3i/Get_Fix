import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/customer/home/view_models/customer_home_cubit/customer_home_cubit.dart';
import 'package:get_fix/features/customer/home/views/widgets/customer_home_screen_body.dart';
import 'package:get_fix/core/widgets/customer_bottom_nav_bar.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomerHomeCubit()..fetchHomeData(),
      child: const Scaffold(
        backgroundColor: Color(0xFFF8FAFC),
        body: CustomerHomeScreenBody(),
        bottomNavigationBar: CustomerBottomNavBar(currentIndex: 0),
      ),
    );
  }
}
