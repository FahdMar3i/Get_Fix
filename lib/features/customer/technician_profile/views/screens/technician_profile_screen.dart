import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import '../widgets/technician_profile_screen_body.dart';
import '../widgets/request_service_bottom_bar.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/customer/technician_profile/view_models/technician_profile_cubit/technician_profile_cubit.dart';

class CustomerTechnicianProfileScreen extends StatelessWidget {
  final TechnicianModel technician;
  final String? requestId;

  const CustomerTechnicianProfileScreen({
    super.key,
    required this.technician,
    this.requestId,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ChatCubit()),
        BlocProvider(
          create: (context) => TechnicianProfileCubit()
            ..fetchTechnicianReviews(technician.id),
        ),
      ],
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8FAFC),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Technician Profile",
            style: AppTextStyles.title20BlackBold,
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.share, color: Colors.black),
              onPressed: () {
                // Handle Share
              },
            ),
          ],
        ),
        body: TechnicianProfileScreenBody(technician: technician),
        bottomNavigationBar: RequestServiceBottomBar(
          technician: technician,
          requestId: requestId,
        ),
      ),
    );
  }
}
