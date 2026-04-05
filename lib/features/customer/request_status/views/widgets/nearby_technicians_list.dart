import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';
import 'package:get_fix/features/customer/request_status/view_models/request_status_cubit/request_status_cubit.dart';
import 'package:get_fix/features/customer/technician_profile/views/screens/technician_profile_screen.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';

class NearbyTechniciansList extends StatelessWidget {
  final List<RequestDetailsModel> technicians;

  const NearbyTechniciansList({super.key, required this.technicians});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    if (technicians.isEmpty) {
      return _buildLoadingState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
          child: Row(
            children: [
              Text(
                "Technicians Nearby",
                style: AppTextStyles.title18Black.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                ),
              ),
              const Spacer(),
              _buildPulseIndicator(),
            ],
          ),
        ),
        SizedBox(height: SizeConfig.height * 0.02),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
          itemCount: technicians.length > 5 ? 5 : technicians.length,
          itemBuilder: (context, index) {
            final tech = technicians[index];
            return FadeInUp(
              duration: const Duration(milliseconds: 600),
              delay: Duration(milliseconds: index * 150),
              child: _TechnicianListItem(tech: tech),
            );
          },
        ),
      ],
    );
  }

  Widget _buildPulseIndicator() {
    return Row(
      children: [
        Text(
          "Searching",
          style: AppTextStyles.title14Grey.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 8),
        Pulse(
          infinite: true,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 6,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 20),
          CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2),
          const SizedBox(height: 16),
          Text(
            "Looking for nearby professionals...",
            style: AppTextStyles.title14Grey.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _TechnicianListItem extends StatelessWidget {
  final RequestDetailsModel tech;
  const _TechnicianListItem({required this.tech});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final requestStatusCubit = context.read<RequestStatusCubit>();
    final requestId = requestStatusCubit.requestId;

    return GestureDetector(
      onTap: () {
        // Map RequestDetailsModel to TechnicianModel
        final technician = TechnicianModel(
          id: tech.technicianId ?? "",
          name: tech.assignedTechnicianName ?? "Professional",
          specialty: tech.assignedTechnicianCategory ?? "Specialist",
          rating: tech.assignedTechnicianRating ?? 0.0,
          distance: tech.distanceInKm ?? 0.0,
          imageUrl: tech.assignedTechnicianAvatar ?? "",
          servicePrice: 250.0,
          lat: tech.lat,
          lng: tech.lng,
          jobsDone: tech.assignedTechnicianJobs ?? 0,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MultiBlocProvider(
              providers: [
                BlocProvider.value(value: requestStatusCubit),
                BlocProvider(create: (context) => ChatCubit()),
              ],
              child: CustomerTechnicianProfileScreen(
                technician: technician,
                requestId: requestId,
              ),
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFF1F5F9)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.2),
                      width: 2,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: tech.assignedTechnicianAvatar != null && tech.assignedTechnicianAvatar!.isNotEmpty
                        ? NetworkImage(tech.assignedTechnicianAvatar!)
                        : null,
                    backgroundColor: const Color(0xFFF1F5F9),
                    child: tech.assignedTechnicianAvatar == null || tech.assignedTechnicianAvatar!.isEmpty
                        ? const Icon(Icons.person, color: Colors.grey)
                        : null,
                  ),
                ),
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tech.assignedTechnicianName ?? "Professional",
                    style: AppTextStyles.title16BlackBold.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        (tech.assignedTechnicianRating ?? 0.0).toStringAsFixed(1),
                        style: AppTextStyles.title14Grey.copyWith(
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.location_on_outlined, color: Color(0xFF94A3B8), size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${tech.distanceInKm?.toStringAsFixed(1) ?? "0.0"} km",
                        style: AppTextStyles.title14Grey.copyWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "PRO",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w900,
                      fontSize: 10,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: Color(0xFFCBD5E1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
