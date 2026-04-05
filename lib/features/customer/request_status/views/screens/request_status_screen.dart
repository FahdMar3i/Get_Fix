import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/customer_bottom_nav_bar.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_cubit.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_state.dart';
import 'package:get_fix/features/customer/request_status/views/widgets/request_status_screen_body.dart';

import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';

class RequestStatusScreen extends StatelessWidget {
  final String requestId;
  const RequestStatusScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => RequestStatusCubit(requestId: requestId)..listenToRequest(),
        ),
        BlocProvider(create: (context) => ChatCubit()),
      ],
      child: BlocListener<RequestStatusCubit, RequestStatusState>(
        listener: (context, state) {
          if (state is RequestStatusCancelled) {
            Future.delayed(const Duration(seconds: 2), () {
              if (context.mounted) Navigator.pop(context);
            });
          }
        },
        child: BlocBuilder<RequestStatusCubit, RequestStatusState>(
          builder: (context, state) {
            String title = "Request Status";
            if (state is RequestStatusAssigned) {
              title = (state.details.status == 'accepted' || state.details.status == 'in_progress')
                  ? "Technician En Route"
                  : "Awaiting Approval";
            }

            return Scaffold(
              backgroundColor: const Color(0xFFF8FAFC),
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
                title: Text(
                  title,
                  style: AppTextStyles.title20BlackBold.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.black, // Explicitly black
                  ),
                ),
                centerTitle: true,
              ),
              body: const RequestStatusScreenBody(),
              bottomNavigationBar: const CustomerBottomNavBar(currentIndex: 1),
            );
          },
        ),
      ),
    );
  }
}
