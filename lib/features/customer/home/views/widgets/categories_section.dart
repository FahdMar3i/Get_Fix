import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/features/customer/home/models/category_model.dart';
import 'package:get_fix/features/customer/home/views/widgets/category_item.dart';

class CategoriesSection extends StatelessWidget {
  final List<CategoryModel> categories;
  const CategoriesSection({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Categories",
              style: AppTextStyles.title20BlackBold,
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.allCategoriesScreen);
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
              ),
              child: Text(
                "View All",
                style: AppTextStyles.title16BlackBold.copyWith(
                  fontSize: 14,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              return FlipInY(
                duration: const Duration(milliseconds: 500),
                delay: Duration(milliseconds: 200 + (index * 100)),
                child: CategoryItem(category: categories[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
