import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/request_status/views/screens/request_status_screen.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_cubit.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_state.dart';
import 'package:get_fix/features/customer/service_request/views/widgets/service_request_screen_body.dart';

class ServiceRequestScreen extends StatelessWidget {
  final TechnicianModel? technician;
  const ServiceRequestScreen({super.key, this.technician});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ServiceRequestCubit(technicianId: technician?.id),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: _buildAppBar(context),
        body: ServiceRequestScreenBody(technician: technician),
        bottomSheet: _buildBottomAction(context),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        "New Service Request",
        style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
      ),
    );
  }

  Widget _buildBottomAction(BuildContext rootContext) {
    return BlocConsumer<ServiceRequestCubit, ServiceRequestState>(
      listener: (context, state) {
        if (state is ServiceRequestSuccess) {
          if (state.isGlobal) {
            Navigator.pushReplacement(
              rootContext,
              MaterialPageRoute(
                builder: (context) => RequestStatusScreen(requestId: state.requestId),
              ),
            );
          } else {
            // After successful specific booking, always take them to the bookings tab
            Navigator.pushNamedAndRemoveUntil(
              rootContext,
              RouteNames.customerBookingsScreen,
              (route) => false,
            );
          }
        }
      },
      builder: (context, state) {
        bool isLoading = state is ServiceRequestSubmitting;

        return SlideInUp(
          duration: const Duration(milliseconds: 700),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 34),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 20,
                  offset: const Offset(0, -6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: CustomElevatedButton(
                    name: isLoading ? "Sending..." : "Send Request",
                    onPressed: isLoading
                        ? () {}
                        : () {
                            context.read<ServiceRequestCubit>().submitRequest();
                          },
                    height: 58,
                    backgroundColor: const Color(0xFFFFD700),
                    textStyle: AppTextStyles.title18Black.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.verified_user_rounded, size: 14, color: Color(0xFF94A3B8)),
                    const SizedBox(width: 6),
                    Text(
                      "SECURE PAYMENT VIA GETFIX PAY",
                      style: AppTextStyles.title16Grey.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
