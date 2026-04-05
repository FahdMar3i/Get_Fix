import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/home/views/widgets/technician_card.dart';

class NearbyTechniciansSection extends StatelessWidget {
  final List<TechnicianModel> technicians;
  const NearbyTechniciansSection({super.key, required this.technicians});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Nearby Technicians",
          style: AppTextStyles.title20BlackBold,
        ),
        const SizedBox(height: 16),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: technicians.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            return FadeInUp(
              duration: const Duration(milliseconds: 600),
              delay: Duration(milliseconds: 300 + (index * 150)),
              child: TechnicianCard(technician: technicians[index]),
            );
          },
        ),
      ],
    );
  }
}
