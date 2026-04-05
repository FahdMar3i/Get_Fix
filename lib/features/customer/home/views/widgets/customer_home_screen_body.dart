import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/features/customer/home/view_models/customer_home_cubit/customer_home_cubit.dart';
import 'package:get_fix/features/customer/home/view_models/customer_home_cubit/customer_home_state.dart';
import 'package:get_fix/features/customer/home/views/widgets/categories_section.dart';
import 'package:get_fix/features/customer/home/views/widgets/customer_app_bar.dart';
import 'package:get_fix/features/customer/home/views/widgets/nearby_technicians_section.dart';
import 'package:get_fix/features/customer/home/views/widgets/promo_banner_widget.dart';
import 'package:get_fix/features/customer/home/views/widgets/search_services_widget.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';

class CustomerHomeScreenBody extends StatelessWidget {
  const CustomerHomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerHomeCubit, CustomerHomeState>(
      builder: (context, state) {
        if (state is CustomerHomeLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is CustomerHomeError) {
          return Center(child: Text(state.message));
        } else if (state is CustomerHomeLoaded) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.05,
                vertical: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeInDown(
                    duration: const Duration(milliseconds: 600),
                    child: CustomerAppBar(
                      userName: state.userName,
                      userImageUrl: state.userImageUrl,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FadeInUp(
                    duration: const Duration(milliseconds: 600),
                    delay: const Duration(milliseconds: 100),
                    child: const SearchServicesWidget(),
                  ),
                  const SizedBox(height: 24),
                  FadeInUp(
                    duration: const Duration(milliseconds: 600),
                    delay: const Duration(milliseconds: 200),
                    child: const PromoBannerWidget(),
                  ),
                  const SizedBox(height: 30),
                  CategoriesSection(categories: state.categories),
                  const SizedBox(height: 30),
                  NearbyTechniciansSection(technicians: state.nearbyTechnicians),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
