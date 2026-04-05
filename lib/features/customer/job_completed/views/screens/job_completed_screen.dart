import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/custom_map_placeholder.dart';
import 'package:get_fix/features/customer/job_completed/models/job_completed_model.dart';
import 'package:intl/intl.dart';

class JobCompletedScreen extends StatelessWidget {
  final JobCompletedModel job;

  const JobCompletedScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.black, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Job Completed",
          style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFE2E8F0)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildSuccessHeader(),
            const SizedBox(height: 32),
            _buildViewReceiptButton(),
            const SizedBox(height: 32),
            _buildJobDetailsCard(context),
            const SizedBox(height: 20),
            _buildMapSection(context),
            const SizedBox(height: 28),
            _buildActionButtons(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Column(
      children: [
        ZoomIn(
          duration: const Duration(milliseconds: 800),
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: Color(0xFF0F172A),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded, color: Colors.white, size: 34),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        FadeInDown(
          delay: const Duration(milliseconds: 300),
          child: Text(
            "Service completed successfully",
            textAlign: TextAlign.center,
            style: AppTextStyles.title20BlackBold.copyWith(fontSize: 22, height: 1.3),
          ),
        ),
        const SizedBox(height: 8),
        FadeInDown(
          delay: const Duration(milliseconds: 400),
          child: Text(
            "Your repair is all set. Thank you for using GetFix!",
            textAlign: TextAlign.center,
            style: AppTextStyles.title16Grey.copyWith(
              fontSize: 14,
              color: const Color(0xFF64748B),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildViewReceiptButton() {
    return FadeInUp(
      delay: const Duration(milliseconds: 500),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFF7C0), // light yellow
          borderRadius: BorderRadius.circular(12),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Text(
                "View Receipt",
                style: AppTextStyles.title16BlackBold.copyWith(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildJobDetailsCard(BuildContext context) {
    return FadeInUp(
      delay: const Duration(milliseconds: 600),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Job Details",
            style: AppTextStyles.title18Black.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildTechnicianRow(),
                _buildDivider(),
                _buildDetailRow(
                  icon: Icons.calendar_today_outlined,
                  label: "DATE",
                  value: DateFormat("MMMM dd, yyyy").format(job.completedAt),
                  trailing: Text(
                    DateFormat("HH:mm a").format(job.completedAt),
                    style: AppTextStyles.title16Grey.copyWith(
                      fontSize: 13,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
                _buildDivider(),
                _buildDetailRow(
                  icon: Icons.payments_outlined,
                  label: "TOTAL PRICE",
                  value: "Paid via ${job.paymentMethod}",
                  trailing: Text(
                    "\$${job.totalPrice.toStringAsFixed(2)}",
                    style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechnicianRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: job.technicianImage.startsWith('assets') 
                  ? AssetImage(job.technicianImage)
                  : NetworkImage(job.technicianImage) as ImageProvider,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "TECHNICIAN",
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  job.technicianName,
                  style: AppTextStyles.title16BlackBold.copyWith(fontSize: 15),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFFFFF7C0),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.chat_bubble_rounded, size: 18, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7C0),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.black, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.title16Grey.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: AppTextStyles.title16BlackBold.copyWith(fontSize: 15),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1, color: Color(0xFFF1F5F9)),
    );
  }

  Widget _buildMapSection(BuildContext context) {
    return FadeInUp(
      delay: const Duration(milliseconds: 700),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: const CustomMapPlaceholder(
          height: 180,
          borderRadius: 20,
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        ElasticIn(
          delay: const Duration(milliseconds: 800),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  RouteNames.rateTechnicianScreen,
                  arguments: {
                    'technicianName': job.technicianName,
                    'technicianImage': job.technicianImage,
                    'technicianId': job.technicianId,
                    'requestId': job.requestId,
                  },
                );
              },
              icon: const Icon(Icons.star, color: Colors.black, size: 22),
              label: Text(
                "Rate Technician",
                style: AppTextStyles.title18Black.copyWith(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        FadeInUp(
          delay: const Duration(milliseconds: 900),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFE2E8F0), width: 2),
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                "Back to Home",
                style: AppTextStyles.title16Grey.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: const Color(0xFF64748B),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
