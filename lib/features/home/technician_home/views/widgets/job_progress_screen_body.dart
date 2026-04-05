import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/home/technician_home/models/job_model.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_state.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_state.dart';

class JobProgressScreenBody extends StatefulWidget {
  final JobModel job;
  const JobProgressScreenBody({super.key, required this.job});

  @override
  State<JobProgressScreenBody> createState() => _JobProgressScreenBodyState();
}

class _JobProgressScreenBodyState extends State<JobProgressScreenBody> {
  late JobModel _liveJob;

  @override
  void initState() {
    super.initState();
    _liveJob = widget.job;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<TechnicianHomeCubit, TechnicianHomeState>(
          listener: (context, state) {
            if (state is TechnicianHomeLoading) {
              CustomQuickAlert.loading();
            } else if (state is TechnicianHomeError) {
              CustomQuickAlert.dismiss();
              CustomQuickAlert.error(title: "Error", message: state.message);
            } else if (state is TechnicianHomeJobStarted) {
              CustomQuickAlert.dismiss();
              setState(() {
                _liveJob = _liveJob.copyWith(status: 'in_progress');
              });
              CustomQuickAlert.success(
                title: "Job Started",
                message: "Good luck with your work!",
              );
            } else if (state is TechnicianHomeJobCompleted) {
              CustomQuickAlert.dismiss();
              CustomQuickAlert.success(
                title: "Job Completed!",
                message: "Great work! Returning home...",
              ).then((_) {
                Navigator.pop(context); // Go back home
              });
            } else if (state is TechnicianHomeLoaded) {
               // Update our liveJob from the state if needed
               final updatedJob = state.todaysJobs.firstWhere(
                 (j) => j.id == _liveJob.id,
                 orElse: () => _liveJob,
               );
               if (updatedJob.status != _liveJob.status) {
                 setState(() => _liveJob = updatedJob);
               }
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
            } else if (state is ChatRoomCreated || state is ChatRoomLoaded) {
              CustomQuickAlert.dismiss();
              dynamic chatRoom;
              if (state is ChatRoomCreated) chatRoom = state.chatRoom;
              if (state is ChatRoomLoaded) chatRoom = state.chatRoom;
              
              Navigator.pushNamed(
                context,
                RouteNames.chatDetailScreen,
                arguments: chatRoom,
              );
            }
          },
        ),
      ],
      child: Stack(
        children: [
          _buildMap(_liveJob),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context, _liveJob),
                SizedBox(height: SizeConfig.height * 0.02),
                _buildAddressBar(_liveJob),
              ],
            ),
          ),
          _buildBottomPanel(context, _liveJob),
        ],
      ),
    );
  }

  Widget _buildMap(JobModel liveJob) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: liveJob.coordinates ?? const LatLng(37.7749, -122.4194),
        initialZoom: 15,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.getfix.app',
        ),
        if (liveJob.coordinates != null)
          MarkerLayer(
            markers: [
              Marker(
                point: liveJob.coordinates!,
                width: 120,
                height: 80,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        "${(liveJob.distance * 2).toInt().clamp(1, 60)} MINS AWAY",
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFD600),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.build, color: Colors.black, size: 24),
                    ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, JobModel liveJob) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white,
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Job #${liveJob.id.length >= 4 ? liveJob.id.substring(0, 4) : liveJob.id}",
                style: AppTextStyles.title18Black.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                liveJob.status == 'accepted'
                    ? "AWAITING ARRIVAL"
                    : liveJob.status == 'in_progress'
                        ? "JOB IN PROGRESS"
                        : liveJob.status.toUpperCase(),
                style: AppTextStyles.title16Grey.copyWith(
                  fontSize: 12,
                  color: liveJob.status == 'in_progress' ? Colors.green.shade700 : Colors.blueGrey,
                  fontWeight: liveJob.status == 'in_progress' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Top Chat icon removed as requested
        ],
      ),
    );
  }

  Widget _buildAddressBar(JobModel liveJob) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFFEAB308), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              liveJob.location,
              style: AppTextStyles.title16BlackBold.copyWith(fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomPanel(BuildContext context, JobModel liveJob) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E5D54),
                      borderRadius: BorderRadius.circular(12),
                      image: liveJob.customerAvatar != null
                          ? DecorationImage(
                              image: NetworkImage(liveJob.customerAvatar!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: liveJob.customerAvatar == null
                        ? const Icon(Icons.person, color: Colors.white)
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          liveJob.customerName ?? "Customer",
                          style: AppTextStyles.title18Black.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (liveJob.customerId != null && liveJob.technicianId != null) {
                        context.read<ChatCubit>().findOrCreateRoom(
                              liveJob.customerId!,
                              liveJob.technicianId!,
                            );
                      }
                    },
                    child: _buildActionIcon(
                      Icons.message,
                      const Color(0xFFFFD600),
                      iconColor: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      CustomQuickAlert.info(
                        title: "Coming Soon!",
                        message: "Voice calls will be available in the next update.",
                      );
                    },
                    child: _buildActionIcon(
                      Icons.phone,
                      const Color(0xFFF1F5F9),
                      iconColor: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildQuickAction(
                  Icons.directions_car_filled,
                  "NAVIGATE",
                  () async {
                    if (liveJob.coordinates != null) {
                      final url =
                          'https://www.google.com/maps/search/?api=1&query=${liveJob.coordinates!.latitude},${liveJob.coordinates!.longitude}';
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launchUrl(Uri.parse(url));
                      }
                    }
                  },
                ),
                _buildQuickAction(Icons.more_horiz, "MORE", () {}),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: liveJob.status == 'accepted'
                        ? () => context.read<TechnicianHomeCubit>().startJob(liveJob.id)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: liveJob.status == 'in_progress' ? Colors.green.shade50 : const Color(0xFFF1F7FF),
                      foregroundColor: liveJob.status == 'in_progress' ? Colors.green : const Color(0xFF2563EB),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          liveJob.status == 'in_progress' ? Icons.check : Icons.play_arrow_rounded,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          liveJob.status == 'in_progress' ? "STARTED" : "Start Job",
                          style: AppTextStyles.title16BlackBold.copyWith(
                            color: liveJob.status == 'in_progress' ? Colors.green : const Color(0xFF2563EB),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: liveJob.status == 'in_progress'
                        ? () => context.read<TechnicianHomeCubit>().completeJob(liveJob.id)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD600),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.check_circle, size: 22),
                        const SizedBox(width: 8),
                        Text("Complete", style: AppTextStyles.title16BlackBold),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, Color bgColor, {Color iconColor = Colors.black}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
      child: Icon(icon, color: iconColor, size: 24),
    );
  }

  Widget _buildQuickAction(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF1E293B)),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}
