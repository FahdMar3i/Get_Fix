import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/customer/home/view_models/category_technicians_cubit/category_technicians_cubit.dart';
import 'package:get_fix/features/customer/home/views/widgets/category_technicians_screen_body.dart';

class CategoryTechniciansScreen extends StatelessWidget {
  final String categoryTitle;
  const CategoryTechniciansScreen({super.key, required this.categoryTitle});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryTechniciansCubit()..fetchCategoryTechnicians(categoryTitle),
      child: Scaffold(
        body: CategoryTechniciansScreenBody(categoryTitle: categoryTitle),
      ),
    );
  }
}
