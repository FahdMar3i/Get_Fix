import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/widgets/custom_app_bar.dart';
import 'package:get_fix/core/widgets/customer_bottom_nav_bar.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';
import 'package:get_fix/features/customer/technician_tracking/view_models/tracking_cubit/tracking_cubit.dart';
import 'package:get_fix/features/customer/technician_tracking/views/widgets/technician_en_route_body.dart';

class TechnicianEnRouteScreen extends StatelessWidget {
  final RequestDetailsModel details;
  const TechnicianEnRouteScreen({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TrackingCubit(details)..startTracking(),
      child: const Scaffold(
        appBar: CustomAppBar(
          shopName: "Technician En Route",
        ),
        body: TechnicianEnRouteBody(),
        bottomNavigationBar: CustomerBottomNavBar(currentIndex: 1), // Assuming index 1 serves for active Jobs/Bookings
      ),
    );
  }
}
