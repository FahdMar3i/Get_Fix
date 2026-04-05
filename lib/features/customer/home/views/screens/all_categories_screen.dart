import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/customer/home/view_models/all_categories_cubit/all_categories_cubit.dart';
import 'package:get_fix/features/customer/home/views/widgets/all_categories_screen_body.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';

class AllCategoriesScreen extends StatelessWidget {
  const AllCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AllCategoriesCubit()..loadCategories(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'All Categories',
            style: AppTextStyles.title20BlackBold,
          ),
        ),
        body: const AllCategoriesScreenBody(),
      ),
    );
  }
}
