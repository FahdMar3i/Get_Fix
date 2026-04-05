import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/technician_tracking/view_models/tracking_cubit/tracking_cubit.dart';
import 'package:get_fix/features/customer/technician_tracking/view_models/tracking_cubit/tracking_state.dart';
import 'package:get_fix/features/customer/technician_tracking/views/widgets/estimated_arrival_card.dart';
import 'package:get_fix/features/customer/technician_tracking/views/widgets/tracking_job_details.dart';
import 'package:get_fix/features/customer/technician_tracking/views/widgets/tracking_map_section.dart';
import 'package:get_fix/features/customer/technician_tracking/views/widgets/your_technician_card.dart';
import 'package:animate_do/animate_do.dart';

class TechnicianEnRouteBody extends StatelessWidget {
  const TechnicianEnRouteBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrackingCubit, TrackingState>(
      builder: (context, state) {
        final details = state.details;
        
        return Stack(
          children: [
            // Map fills the background
            const Positioned.fill(
              bottom: 300, // Show upper portion of map
              child: TrackingMapSection(),
            ),
            
            // Reusable content sheet 
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.70,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xFFF8FAFC), // very light grayish blue
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 24, bottom: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: FadeInUp(
                          duration: const Duration(milliseconds: 600),
                          child: EstimatedArrivalCard(
                            minutes: details.estimatedMinutes,
                            status: details.statusText,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: FadeInUp(
                          duration: const Duration(milliseconds: 600),
                          delay: const Duration(milliseconds: 200),
                          child: YourTechnicianCard(
                            avatar: details.technicianAvatar,
                            name: details.technicianName,
                            rating: details.technicianRating,
                            role: details.technicianRole,
                            onCallPressed: () {},
                            onMessagePressed: () {},
                            onViewProfilePressed: () {
                              final techModel = TechnicianModel(
                                id: 'tracking_tech',
                                name: details.technicianName,
                                specialty: details.technicianRole,
                                rating: details.technicianRating,
                                distance: 0.0,
                                imageUrl: details.technicianAvatar,
                              );
                              Navigator.pushNamed(
                                context,
                                RouteNames.customerTechnicianProfileScreen,
                                arguments: techModel,
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      FadeInUp(
                        duration: const Duration(milliseconds: 600),
                        delay: const Duration(milliseconds: 400),
                        child: TrackingJobDetails(
                          jobTitle: details.jobTitle,
                          jobSubtitle: details.jobSubtitle,
                          locationTitle: details.locationTitle,
                          locationSubtitle: details.locationSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
