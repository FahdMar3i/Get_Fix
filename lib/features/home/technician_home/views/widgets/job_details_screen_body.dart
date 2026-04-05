import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/home/technician_home/models/job_model.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_state.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';
import 'package:get_fix/features/chat/models/chat_room_model.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_state.dart';
import 'package:latlong2/latlong.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:get_fix/core/helper/location_helper.dart';

class JobDetailsScreenBody extends StatelessWidget {
  final JobModel job;
  const JobDetailsScreenBody({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<TechnicianHomeCubit, TechnicianHomeState>(
          listener: (context, state) {
            if (state is TechnicianHomeJobAccepted && state.job.id == job.id) {
              Navigator.pushReplacementNamed(
                context,
                RouteNames.jobProgressScreen,
                arguments: {
                  'job': state.job,
                  'cubit': context.read<TechnicianHomeCubit>(),
                },
              );
            }
          },
        ),
        BlocListener<ChatCubit, ChatState>(
          listener: (context, state) {
            if (state is ChatLoading) {
              CustomQuickAlert.loading();
            } else if (state is ChatError) {
              CustomQuickAlert.dismiss();
              CustomQuickAlert.error(title: "Chat Error", message: state.message);
            } else if (state is ChatRoomCreated) {
              CustomQuickAlert.dismiss();
              Navigator.pushNamed(
                context,
                RouteNames.chatDetailScreen,
                arguments: state.chatRoom,
              );
            } else if (state is ChatRoomLoaded) {
              CustomQuickAlert.dismiss();
              Navigator.pushNamed(
                context,
                RouteNames.chatDetailScreen,
                arguments: state.chatRoom,
              );
            }
          },
        ),
      ],
      child: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: SizeConfig.height * 0.02),
                    _buildHeader(),
                    SizedBox(height: SizeConfig.height * 0.03),
                    _buildSummaryCards(),
                    SizedBox(height: SizeConfig.height * 0.04),
                    _buildSectionTitle("Service Description"),
                    SizedBox(height: SizeConfig.height * 0.015),
                    _buildDescriptionBox(),
                    SizedBox(height: SizeConfig.height * 0.04),
                    _buildLocationHeader(),
                    SizedBox(height: SizeConfig.height * 0.015),
                    _buildMapSnippet(),
                    SizedBox(height: SizeConfig.height * 0.03),
                    _buildTimeBanner(),
                    SizedBox(height: SizeConfig.height * 0.04),
                  ],
                ),
              ),
            ),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.01,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          Text(
            "Job Details",
            style: AppTextStyles.title24BlackBold.copyWith(fontSize: 18),
          ),
          IconButton(
            onPressed: () {
              if (job.customerId != null && job.technicianId != null) {
                context.read<ChatCubit>().findOrCreateRoom(
                  job.customerId!,
                  job.technicianId!,
                );
              }
            },
            icon: const Icon(Icons.chat_bubble_outline_rounded),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final shortId = job.id.length >= 8
        ? job.id.substring(0, 8).toUpperCase()
        : job.id.toUpperCase();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF9E7),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                "HIGH PRIORITY",
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "REQUEST #$shortId",
              style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.015),
        Text(
          job.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.title32TextPrimaryBold.copyWith(
            fontSize: 26,
            color: const Color(0xFF0F172A),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard(
          icon: Icons.account_balance_wallet_outlined,
          title: "Price Offered",
          value: job.price,
        ),
        FutureBuilder<LatLng?>(
          future: LocationHelper.getCurrentLocation(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildStatCard(
                icon: Icons.location_on_outlined,
                title: "Est. Distance",
                value: SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
              );
            }
            
            LatLng? myLocation = snapshot.data;
            double distanceValue = 0;

            if (myLocation != null && job.coordinates != null) {
              distanceValue = LocationHelper.calculateDistance(myLocation, job.coordinates!);
            }
            
            String displayValue;
            if (distanceValue > 0) {
              displayValue = "${distanceValue.toStringAsFixed(1)} km";
            } else if (job.coordinates == null) {
              displayValue = "N/A";
            } else if (snapshot.hasError || myLocation == null) {
              displayValue = "GPS Off";
            } else {
              displayValue = "Near you";
            }

            return _buildStatCard(
              icon: Icons.location_on_outlined,
              title: "Est. Distance",
              value: displayValue,
            );
          }
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required dynamic value,
  }) {
    return Container(
      width: SizeConfig.width * 0.43,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                title,
                style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          value is Widget 
            ? value 
            : Text(
                value.toString(),
                style: AppTextStyles.title24BlackBold.copyWith(fontSize: 22),
              ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.title18Black.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildDescriptionBox() {
    final desc = job.subtitle.isNotEmpty
        ? "${job.title} - ${job.subtitle}"
        : job.title;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(
        desc,
        style: AppTextStyles.title16Grey.copyWith(
          fontSize: 14,
          height: 1.6,
          color: const Color(0xFF334155),
        ),
      ),
    );
  }

  Widget _buildLocationHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSectionTitle("Customer Location"),
        Flexible(
          child: Text(
            job.location.isNotEmpty ? job.location : "Location not specified",
            style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildMapSnippet() {
    final LatLng? coords = job.coordinates;

    if (coords == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 200,
          color: Colors.grey.shade100,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_off, color: Colors.grey.shade400, size: 48),
                const SizedBox(height: 8),
                Text(
                  "Location not available",
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 200,
        child: FlutterMap(
          options: MapOptions(
            initialCenter: coords,
            initialZoom: 14,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.getfix.app',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: coords,
                  width: 50,
                  height: 55,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.4),
                              blurRadius: 10,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.location_on_rounded,
                            color: Colors.white, size: 22),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF9E7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.access_time_filled, color: Color(0xFFEAB308)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "REQUESTED TIME",
                style: AppTextStyles.title16Grey.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "ASAP • Within 2 hours",
                style: AppTextStyles.title16BlackBold.copyWith(fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    if (job.status != 'pending') return const SizedBox.shrink();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                context.read<TechnicianHomeCubit>().rejectJob(job.id);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.close, size: 20),
              label: const Text("Reject"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF1F5F9),
                foregroundColor: const Color(0xFF475569),
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                context.read<TechnicianHomeCubit>().acceptJob(job.id);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.check_circle, size: 20),
              label: const Text("Accept Job"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
