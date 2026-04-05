import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/auth/technician_signup/view_models/technician_signup_cubit/technician_signup_cubit.dart';
import 'package:get_fix/features/auth/technician_signup/view_models/technician_signup_cubit/technician_signup_state.dart';
import 'package:get_fix/features/auth/technician_signup/views/screens/location_picker_screen.dart';
import 'package:latlong2/latlong.dart';

class LocationPickerField extends StatelessWidget {
  const LocationPickerField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianSignupCubit, TechnicianSignupState>(
      buildWhen: (prev, curr) =>
          curr is TechnicianSignupLocationSelected ||
          curr is TechnicianSignupInitial,
      builder: (context, state) {
        final cubit = context.read<TechnicianSignupCubit>();
        final bool hasLocation =
            cubit.selectedLat != null && cubit.selectedLng != null;

        return FadeInUp(
          duration: const Duration(milliseconds: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "SERVICE LOCATION",
                style: AppTextStyles.title18PrimaryColorW500
                    .copyWith(fontSize: 14),
              ),
              SizedBox(height: SizeConfig.height * 0.01),
              GestureDetector(
                onTap: () async {
                  LatLng? initialLoc;
                  if (cubit.selectedLat != null && cubit.selectedLng != null) {
                    initialLoc = LatLng(cubit.selectedLat!, cubit.selectedLng!);
                  }
                  final result = await Navigator.push<LatLng>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LocationPickerScreen(
                        initialLocation: initialLoc,
                      ),
                    ),
                  );
                  if (result != null) {
                    cubit.setLocation(result.latitude, result.longitude);
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: SizeConfig.height * 0.09,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: hasLocation
                        ? Colors.green.shade50
                        : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: hasLocation
                          ? Colors.green.shade400
                          : AppColors.primary.withOpacity(0.25),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: (hasLocation ? Colors.green : AppColors.primary)
                            .withOpacity(0.06),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: (hasLocation
                                    ? Colors.green.shade400
                                    : AppColors.primary)
                                .withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            hasLocation
                                ? Icons.location_on_rounded
                                : Icons.map_rounded,
                            color: hasLocation
                                ? Colors.green.shade600
                                : AppColors.primary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                hasLocation
                                    ? "Location Selected"
                                    : "Select Your Location",
                                style:
                                    AppTextStyles.title16BlackBold.copyWith(
                                  fontSize: 14,
                                  color: hasLocation
                                      ? Colors.green.shade700
                                      : Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (hasLocation)
                                Text(
                                  "${cubit.selectedLat!.toStringAsFixed(5)}, ${cubit.selectedLng!.toStringAsFixed(5)}",
                                  style: AppTextStyles.title16Grey.copyWith(
                                    fontSize: 11,
                                    color: Colors.green.shade500,
                                  ),
                                )
                              else
                                Text(
                                  "Tap to open map and pin your location",
                                  style: AppTextStyles.title16Grey.copyWith(
                                    fontSize: 11,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Icon(
                          hasLocation
                              ? Icons.check_circle_rounded
                              : Icons.chevron_right_rounded,
                          color: hasLocation
                              ? Colors.green.shade500
                              : Colors.grey,
                          size: 24,
                        ),
                      ],
                    ),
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
