import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_cubit.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/service_request/views/widgets/add_photos_section.dart';
import 'package:get_fix/features/customer/service_request/views/widgets/describe_issue_section.dart';
import 'package:get_fix/features/customer/service_request/views/widgets/price_offer_section.dart';
import 'package:get_fix/features/customer/service_request/views/widgets/target_technicians_section.dart';

class ServiceRequestScreenBody extends StatelessWidget {
  final TechnicianModel? technician;
  const ServiceRequestScreenBody({super.key, this.technician});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInDown(
            duration: const Duration(milliseconds: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Service Details",
                  style: AppTextStyles.title24BlackBold.copyWith(
                    fontSize: 26,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Describe your issue and set your price to get the best offers from nearby professionals.",
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 14,
                    color: const Color(0xFF64748B),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          FadeInUp(
            duration: const Duration(milliseconds: 600),
            child: DescribeIssueSection(
              controller: context.read<ServiceRequestCubit>().descriptionController,
            ),
          ),
          const SizedBox(height: 24),
          FadeInUp(
            duration: const Duration(milliseconds: 600),
            delay: const Duration(milliseconds: 100),
            child: const AddPhotosSection(),
          ),
          const SizedBox(height: 24),
          FadeInUp(
            duration: const Duration(milliseconds: 600),
            delay: const Duration(milliseconds: 200),
            child: PriceOfferSection(
              controller: context.read<ServiceRequestCubit>().priceController,
            ),
          ),
          const SizedBox(height: 24),
          FadeInUp(
            duration: const Duration(milliseconds: 600),
            delay: const Duration(milliseconds: 300),
            child: TargetTechniciansSection(technician: technician),
          ),
          const SizedBox(height: 100), // padding for bottom bar
        ],
      ),
    );
  }
}
