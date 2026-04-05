import 'package:flutter/material.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/customer/main/view_models/main_screen_cubit/main_screen_cubit.dart';

class CustomerBottomNavBar extends StatelessWidget {
  final int currentIndex;
  const CustomerBottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        if (index == currentIndex) return;

        // Try to switch tabs if MainScreenCubit is present
        try {
          final cubit = context.read<MainScreenCubit>();
          cubit.changeTab(index);
        } catch (_) {
          // Fallback to route navigation if not inside MainScreen provider
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, RouteNames.customerHomeScreen);
              break;
            case 1:
              Navigator.pushReplacementNamed(context, RouteNames.customerBookingsScreen);
              break;
            case 2:
              // Navigator.pushReplacementNamed(context, RouteNames.customerMessagesScreen);
              break;
            case 3:
              Navigator.pushReplacementNamed(context, RouteNames.customerProfileScreen);
              break;
          }
        }
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      selectedLabelStyle: AppTextStyles.title16BlackBold.copyWith(fontSize: 12),
      unselectedLabelStyle: AppTextStyles.title16Grey.copyWith(fontSize: 12),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home_filled),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month_outlined),
          activeIcon: Icon(Icons.calendar_month),
          label: "Bookings",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          activeIcon: Icon(Icons.chat_bubble),
          label: "Messages",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle_outlined),
          activeIcon: Icon(Icons.account_circle),
          label: "Profile",
        ),
      ],
    );
  }
}
