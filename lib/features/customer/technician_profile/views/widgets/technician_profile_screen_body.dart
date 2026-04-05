import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';

import 'profile_header_widget.dart';
import 'profile_stats_row.dart';
import 'about_section_widget.dart';
import 'service_area_map_widget.dart';
import 'customer_reviews_section.dart';

class TechnicianProfileScreenBody extends StatelessWidget {
  final TechnicianModel technician;

  const TechnicianProfileScreenBody({
    super.key,
    required this.technician,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
        vertical: SizeConfig.height * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ProfileHeaderWidget(technician: technician),
          SizedBox(height: SizeConfig.height * 0.03),
          ProfileStatsRow(technician: technician),
          SizedBox(height: SizeConfig.height * 0.03),
          AboutSectionWidget(technician: technician),
          SizedBox(height: SizeConfig.height * 0.03),
          const ServiceAreaMapWidget(),
          SizedBox(height: SizeConfig.height * 0.03),
          const CustomerReviewsSection(),
          SizedBox(height: SizeConfig.height * 0.03),
        ],
      ),
    );
  }
}
