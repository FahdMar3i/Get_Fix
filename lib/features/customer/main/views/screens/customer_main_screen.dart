import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/customer_bottom_nav_bar.dart';
import 'package:get_fix/features/customer/bookings/views/widgets/bookings_screen_body.dart';
import 'package:get_fix/features/customer/home/views/widgets/customer_home_screen_body.dart';
import 'package:get_fix/features/customer/main/view_models/main_screen_cubit/main_screen_cubit.dart';
import 'package:get_fix/features/customer/bookings/view_models/bookings_cubit/bookings_cubit.dart';
import 'package:get_fix/features/customer/home/view_models/customer_home_cubit/customer_home_cubit.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';

import 'package:get_fix/features/chat/views/screens/chat_screen.dart';
import 'package:get_fix/features/customer/profile/view_models/customer_profile_cubit/customer_profile_cubit.dart';
import 'package:get_fix/features/customer/profile/view_models/customer_profile_cubit/customer_profile_state.dart';
import 'package:get_fix/features/customer/profile/views/widgets/customer_profile_body.dart';

class CustomerMainScreen extends StatelessWidget {
  const CustomerMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MainScreenCubit()),
        BlocProvider(create: (context) => CustomerHomeCubit()..fetchHomeData()),
        BlocProvider(create: (context) => BookingsCubit()..fetchBookings()),
        BlocProvider(create: (context) => ChatCubit()),
        BlocProvider(create: (context) => CustomerProfileCubit()..getProfile()),
      ],
      child: BlocBuilder<MainScreenCubit, MainScreenState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            body: IndexedStack(
              index: state.selectedIndex,
              children: [
                const CustomerHomeScreenBody(),
                const BookingsScreenBody(),
                const ChatScreen(showBottomNav: false),
                BlocBuilder<CustomerProfileCubit, CustomerProfileState>(
                  builder: (context, state) {
                    if (state is CustomerProfileLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is CustomerProfileLoaded) {
                      return CustomerProfileBody(profile: state.profile);
                    } else if (state is CustomerProfileError) {
                      return Center(child: Text(state.message));
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
            bottomNavigationBar: CustomerBottomNavBar(currentIndex: state.selectedIndex),
          );
        },
      ),
    );
  }
}
