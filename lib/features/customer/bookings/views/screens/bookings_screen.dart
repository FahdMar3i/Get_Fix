import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/customer/bookings/view_models/bookings_cubit/bookings_cubit.dart';
import 'package:get_fix/features/customer/bookings/views/widgets/bookings_screen_body.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => BookingsCubit()..listenToBookings()),
        BlocProvider(create: (context) => ChatCubit()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: Text(
            "My Bookings",
            style: AppTextStyles.title20BlackBold,
          ),
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.black),
          ),
        ),
        body: const BookingsScreenBody(),
      ),
    );
  }
}
