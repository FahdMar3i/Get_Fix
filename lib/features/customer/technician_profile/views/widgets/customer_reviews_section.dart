import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/technician_profile/view_models/technician_profile_cubit/technician_profile_cubit.dart';
import 'package:get_fix/features/customer/technician_profile/view_models/technician_profile_cubit/technician_profile_state.dart';
import 'package:get_fix/features/customer/technician_profile/models/review_model.dart';
import 'package:intl/intl.dart';

class CustomerReviewsSection extends StatelessWidget {
  const CustomerReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianProfileCubit, TechnicianProfileState>(
      builder: (context, state) {
        if (state is TechnicianProfileLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is TechnicianProfileLoaded) {
          final reviews = state.reviews;
          final reviewsCount = state.reviewsCount;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Customer Reviews",
                    style: AppTextStyles.title20BlackBold.copyWith(fontSize: 18),
                  ),
                  if (reviewsCount > 0)
                    Text(
                      "View All ($reviewsCount)",
                      style: AppTextStyles.title16BlackBold.copyWith(
                        fontSize: 14,
                        color: const Color(0xFFFACC15),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (reviews.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      "No reviews yet for this technician.",
                      style: AppTextStyles.title14Grey,
                    ),
                  ),
                )
              else
                ...reviews.map((review) => _buildReviewCard(review)).toList(),
            ],
          );
        } else if (state is TechnicianProfileError) {
          return Center(child: Text("Error loading reviews: ${state.message}"));
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildReviewCard(ReviewModel review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            offset: const Offset(0, 4),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Reviewer Avatar
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFFED7AA),
                backgroundImage: review.customerImageUrl != null && review.customerImageUrl!.isNotEmpty
                    ? NetworkImage(review.customerImageUrl!)
                    : null,
                child: review.customerImageUrl == null || review.customerImageUrl!.isEmpty
                    ? const Icon(Icons.person, color: Colors.orange, size: 20)
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.customerName,
                      style: AppTextStyles.title16BlackBold.copyWith(
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      DateFormat('MMM dd, yyyy').format(review.createdAt),
                      style: AppTextStyles.title16Grey.copyWith(
                        fontSize: 12,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              // Stars
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star,
                    color: index < review.rating ? const Color(0xFFFACC15) : Colors.grey.shade300,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            review.comment,
            style: AppTextStyles.title16Grey.copyWith(
              fontSize: 13,
              height: 1.5,
              color: const Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }
}
