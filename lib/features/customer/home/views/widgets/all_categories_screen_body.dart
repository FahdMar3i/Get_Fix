import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/enums/specialty.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/features/customer/home/view_models/all_categories_cubit/all_categories_cubit.dart';
import 'package:get_fix/features/customer/home/view_models/all_categories_cubit/all_categories_state.dart';

class AllCategoriesScreenBody extends StatelessWidget {
  const AllCategoriesScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllCategoriesCubit, AllCategoriesState>(
      builder: (context, state) {
        if (state is AllCategoriesLoading) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        } else if (state is AllCategoriesError) {
          return Center(child: Text(state.message, style: AppTextStyles.title16BlackBold));
        } else if (state is AllCategoriesLoaded) {
          return GridView.builder(
            padding: EdgeInsets.all(SizeConfig.width * 0.05),
            itemCount: state.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final specialty = state.categories[index];
              return FadeInUp(
                duration: const Duration(milliseconds: 500),
                delay: Duration(milliseconds: 100 * index),
                child: CategoryCard(specialty: specialty),
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Specialty specialty;
  const CategoryCard({super.key, required this.specialty});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteNames.categoryTechniciansScreen,
          arguments: specialty.displayName,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                specialty.icon,
                color: AppColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                specialty.displayName,
                textAlign: TextAlign.center,
                style: AppTextStyles.title16BlackBold.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF334155),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
