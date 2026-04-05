import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_cubit.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_state.dart';
import 'package:get_fix/features/customer/request_status/views/widgets/nearby_technicians_list.dart';
import 'package:get_fix/features/customer/request_status/views/widgets/request_status_header.dart';
import 'package:get_fix/features/customer/request_status/views/widgets/request_status_map.dart';
import 'package:get_fix/features/customer/request_status/views/widgets/service_details_card.dart';
import 'package:get_fix/features/customer/request_status/views/widgets/assigned_technician_card.dart';
import 'package:get_fix/features/customer/request_status/views/widgets/estimated_arrival_card.dart';

class RequestStatusScreenBody extends StatelessWidget {
  const RequestStatusScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestStatusCubit, RequestStatusState>(
      builder: (context, state) {
        if (state is RequestStatusLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final isAssigned = state is RequestStatusAssigned;

        return SingleChildScrollView(
          child: Column(
            children: [
              // 1. Map at the top
              RequestStatusMap(isHeader: isAssigned),

              // 2. Details Container (Overlapping when assigned)
              Transform.translate(
                offset: Offset(0, isAssigned ? -30 : 0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: isAssigned 
                        ? const BorderRadius.vertical(top: Radius.circular(32))
                        : null,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    children: [
                      if (!isAssigned) ...[
                        FadeInDown(
                          duration: const Duration(milliseconds: 600),
                          child: const RequestStatusHeader(),
                        ),
                        const SizedBox(height: 32),
                      ],

                      if (isAssigned) ...[
                        const EstimatedArrivalCard(),
                        const SizedBox(height: 24),
                        FadeInUp(
                          duration: const Duration(milliseconds: 600),
                          child: AssignedTechnicianCard(details: state.details),
                        ),
                      ] else if (state is RequestStatusSearching)
                        NearbyTechniciansList(technicians: state.nearbyPros),

                      const SizedBox(height: 32),
                      FadeInUp(
                        duration: const Duration(milliseconds: 600),
                        child: ServiceDetailsCard(details: state.details),
                      ),
                      
                      const SizedBox(height: 48),
                      if (state is RequestStatusSearching || isAssigned)
                        TextButton(
                          onPressed: () => context.read<RequestStatusCubit>().cancelRequest(),
                          child: Text(
                            "Cancel Request",
                            style: AppTextStyles.title16BlackBold.copyWith(
                              color: Colors.redAccent,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
