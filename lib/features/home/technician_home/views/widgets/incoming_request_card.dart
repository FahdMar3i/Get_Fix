import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/home/technician_home/models/job_model.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import 'package:latlong2/latlong.dart';

class IncomingRequestCard extends StatelessWidget {
  final String title;
  final String price;
  final String distance;
  final String location;
  final String estTime;
  final LatLng? coordinates;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final JobModel job;

  const IncomingRequestCard({
    super.key,
    required this.title,
    required this.price,
    required this.distance,
    required this.location,
    required this.estTime,
    this.coordinates,
    required this.onAccept,
    required this.onReject,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        RouteNames.jobDetailsScreen,
        arguments: {
          'job': job,
          'cubit': context.read<TechnicianHomeCubit>(),
        },
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.title18Black.copyWith(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  price,
                  style: AppTextStyles.title32TextPrimaryBold.copyWith(
                    fontSize: 20,
                    color: const Color(0xFF101828),
                  ),
                ),
              ],
            ),
            SizedBox(height: SizeConfig.height * 0.01),
            Row(
              children: [
                const Icon(Icons.location_on, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    location.isNotEmpty ? location : "Customer Location",
                    style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "$distance • $estTime",
                  style: AppTextStyles.title16Grey.copyWith(fontSize: 12),
                ),
              ],
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            // Map preview
            _buildMapPreview(),
            SizedBox(height: SizeConfig.height * 0.02),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onReject,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF1F5F9),
                      foregroundColor: const Color(0xFF475569),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text("Reject", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onAccept,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text("Accept Job", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapPreview() {
    if (coordinates == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 130,
          color: Colors.grey.shade100,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_off, color: Colors.grey.shade400, size: 32),
                const SizedBox(height: 6),
                Text(
                  "Location not provided",
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 130,
        child: IgnorePointer(
          child: FlutterMap(
            options: MapOptions(
              initialCenter: coordinates!,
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
                    point: coordinates!,
                    width: 40,
                    height: 40,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.location_on, color: Colors.white, size: 22),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
