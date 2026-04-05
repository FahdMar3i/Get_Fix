import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_state.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'technician_header.dart';
import 'earnings_summary_card.dart';
import 'incoming_request_card.dart';
import 'job_list_item.dart';

class TechnicianHomeScreenBody extends StatelessWidget {
  const TechnicianHomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianHomeCubit, TechnicianHomeState>(
      buildWhen: (previous, current) =>
          current is TechnicianHomeLoaded ||
          current is TechnicianHomeError ||
          current is TechnicianHomeLoading,
      builder: (context, state) {
        if (state is TechnicianHomeLoading || state is TechnicianHomeInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is TechnicianHomeError) {
          return Center(
            child: Text(
              "Failed to load: ${state.message}",
              style: AppTextStyles.title16BlackBold,
            ),
          );
        }

        if (state is TechnicianHomeLoaded) {
          final cubit = context.read<TechnicianHomeCubit>();
          final num incomingCount = state.incomingRequests.length;

          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.05,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: SizeConfig.height * 0.02),
                  const TechnicianHeader(),
                  SizedBox(height: SizeConfig.height * 0.03),
                  Row(
                    children: [
                      Text(
                        "Earnings Summary",
                        style: AppTextStyles.title24BlackBold.copyWith(
                          fontSize: 20,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF9E7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "Today",
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      EarningsSummaryCard(
                        title: "Total Revenue",
                        value: "\$" + state.totalRevenue.toStringAsFixed(2),
                        subTitle: "Updated just now",
                        isTrendPositive: true,
                        trendText: "Good job!",
                        icon: Icons.trending_up,
                      ),
                      EarningsSummaryCard(
                        title: "Completed Jobs",
                        value: "${state.completedJobs}",
                        subTitle: "",
                        isTrendPositive: true,
                        trendText: "",
                        icon: Icons.check_circle_outline,
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.04),
                  Row(
                    children: [
                      Text(
                        "Incoming Requests",
                        style: AppTextStyles.title24BlackBold.copyWith(
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFD600),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          incomingCount.toString(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  if (state.incomingRequests.isEmpty)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.height * 0.02,
                        ),
                        child: Text(
                          "No incoming requests right now.",
                          style: AppTextStyles.title16Grey,
                        ),
                      ),
                    )
                  else
                    Column(
                      children: state.incomingRequests.map((req) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: IncomingRequestCard(
                            job: req,
                            title:
                                req.customerName ??
                                req.title, // Prioritize customer name for a simpler look
                            price: req.price,
                            distance: req.distance > 0
                                ? "${req.distance.toStringAsFixed(1)} km"
                                : "3km",
                            location: req.location.isNotEmpty
                                ? req.location
                                : "Customer Location",
                            estTime: req.estTime,
                            coordinates: req.coordinates,
                            onAccept: () => cubit.acceptJob(req.id),
                            onReject: () => cubit.rejectJob(req.id),
                          ),
                        );
                      }).toList(),
                    ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  Text(
                    "Today's Jobs",
                    style: AppTextStyles.title24BlackBold.copyWith(
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  if (state.todaysJobs.isEmpty)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.height * 0.02,
                        ),
                        child: Text(
                          "You don't have any jobs today.",
                          style: AppTextStyles.title16Grey,
                        ),
                      ),
                    )
                  else
                    Column(
                      children: state.todaysJobs.map((job) {
                        bool isCompleted = job.status == 'completed';
                        return JobListItem(
                          title: job.customerName ?? job.title,
                          address: job.location.isNotEmpty
                              ? job.location
                              : "Customer Location",
                          status: job.status.toUpperCase(),
                          isCompleted: isCompleted,
                          icon: isCompleted
                              ? Icons.check_circle_outline
                              : Icons.build_outlined,
                          iconColor: isCompleted
                              ? const Color(0xFF22C55E)
                              : const Color(0xFFEAB308),
                          time: "",
                          onTap: () {
                            final route =
                                (job.status == 'accepted' ||
                                    job.status == 'in_progress')
                                ? RouteNames.jobProgressScreen
                                : RouteNames.jobDetailsScreen;

                            Navigator.pushNamed(
                              context,
                              route,
                              arguments: {
                                'job': job,
                                'cubit': context.read<TechnicianHomeCubit>(),
                              },
                            );
                          },
                        );
                      }).toList(),
                    ),
                  SizedBox(height: SizeConfig.height * 0.05),
                ],
              ),
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}
