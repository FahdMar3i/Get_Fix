import 'package:flutter/material.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class CustomerInteractionSheet extends StatelessWidget {
  const CustomerInteractionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: SizeConfig.width * 0.05,
        right: SizeConfig.width * 0.05,
        top: 12,
        bottom: SizeConfig.height * 0.03,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.03),
          _buildCustomerCard(),
          SizedBox(height: SizeConfig.height * 0.04),
          _buildActionIcons(),
          SizedBox(height: SizeConfig.height * 0.04),
          _buildBottomButtons(context),
        ],
      ),
    );
  }

  Widget _buildCustomerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF1E5631),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.description, color: Colors.white70, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sarah Thompson",
                  style: AppTextStyles.title18Black.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  "Sink Repair & Inspection",
                  style: AppTextStyles.title16Grey.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
          _buildCircularActionButton(
            boxColor: const Color(0xFFFFD600),
            icon: Icons.chat_bubble_outline,
            iconColor: Colors.black,
          ),
          const SizedBox(width: 12),
          _buildCircularActionButton(
            boxColor: const Color(0xFFF1F5F9),
            icon: Icons.phone_outlined,
            iconColor: const Color(0xFF0F172A),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularActionButton({required Color boxColor, required IconData icon, required Color iconColor}) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }

  Widget _buildActionIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildIconLabel(Icons.directions_car_outlined, "NAVIGATE"),
        _buildIconLabel(Icons.attach_money_outlined, "ESTIMATE"),
        _buildIconLabel(Icons.more_horiz_outlined, "MORE"),
      ],
    );
  }

  Widget _buildIconLabel(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF334155), size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.play_arrow_rounded, size: 24),
            label: const Text("Start Job"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF1F5F9),
              foregroundColor: const Color(0xFF0F172A),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(vertical: 20),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.check_circle_outline, size: 24),
            label: const Text("Complete"),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.black,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(vertical: 20),
            ),
          ),
        ),
      ],
    );
  }
}
