import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_cubit.dart';
import 'package:get_fix/features/customer/service_request/view_models/service_request_cubit/service_request_state.dart';
import 'package:animate_do/animate_do.dart';

class AddPhotosSection extends StatelessWidget {
  const AddPhotosSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Add Photos",
              style: AppTextStyles.title18BlackBold,
            ),
            BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
              builder: (context, state) {
                int count = 0;
                if (state is ServiceRequestUpdated) {
                  count = state.selectedPhotos.length;
                }
                return Text(
                  "$count/5",
                  style: AppTextStyles.title14Grey.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          height: 120,
          child: BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
            builder: (context, state) {
              final List<String> photos = (state is ServiceRequestUpdated) ? state.selectedPhotos : [];

              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: photos.length + 1,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  if (index == photos.length) {
                    if (photos.length >= 5) return const SizedBox.shrink();
                    return _buildAddButton(context);
                  }
                  return _buildPhotoCard(context, photos[index], index);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<ServiceRequestCubit>().pickImages(),
      child: Container(
        width: 100,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.2),
            style: BorderStyle.solid,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_photo_alternate_outlined,
                color: AppColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Add More",
              style: AppTextStyles.title12Grey.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoCard(BuildContext context, String path, int index) {
    return FadeInRight(
      duration: const Duration(milliseconds: 400),
      child: Stack(
        children: [
          Container(
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: FileImage(File(path)),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
          Positioned(
            top: 6,
            right: 6,
            child: GestureDetector(
              onTap: () => context.read<ServiceRequestCubit>().removePhoto(index),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  color: Colors.red,
                  size: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
