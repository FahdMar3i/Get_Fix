import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/core/utils/assets/images/app_images.dart';
import 'package:get_fix/core/utils/colors/app_colors.dart';
import 'package:get_fix/core/utils/sizes/sized_config.dart';
import 'package:get_fix/core/utils/styles/app_text_styles.dart';
import 'package:get_fix/core/widgets/custom_elevated_button.dart';
import 'package:get_fix/core/widgets/custom_text_button.dart';
import 'package:get_fix/features/onboarding/models/onboarding_model.dart';
import 'package:get_fix/features/onboarding/view_models/onboarding_cubit/onboarding_cubit.dart';
import 'package:get_fix/features/onboarding/view_models/onboarding_cubit/onboarding_state.dart';
import 'onboarding_page_item.dart';

class OnboardingScreenBody extends StatefulWidget {
  const OnboardingScreenBody({super.key});

  @override
  State<OnboardingScreenBody> createState() => _OnboardingScreenBodyState();
}

class _OnboardingScreenBodyState extends State<OnboardingScreenBody> {
  late PageController _pageController;

  final List<OnboardingModel> _pages = [
    OnboardingModel(
      title: "Find trusted technicians",
      highlightText: "near you",
      subtitle:
          "Search and connect with expert plumbers, electricians, and more for all your home needs.",
      imagePath: AppImages.onboarding2,
    ),
    OnboardingModel(
      title: "Request services instantly",
      subtitle: "Booking a professional is just a few taps away.",
      imagePath: AppImages.onboarding1,
    ),
    OnboardingModel(
      title: "Track technician arrival in real time",
      subtitle:
          "Stay updated on your technician's location and ETA so you can plan your day accordingly.",
      imagePath: AppImages.onboarding3,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                // Decorative background circles - Top Left
                Positioned(
                  top: -SizeConfig.height * 0.05,
                  left: -SizeConfig.width * 0.1,
                  child: FadeInDown(
                    duration: const Duration(milliseconds: 1500),
                    child: Container(
                      width: SizeConfig.width * 0.5,
                      height: SizeConfig.width * 0.5,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.04),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                // Decorative background circles - Bottom Right
                Positioned(
                  bottom: SizeConfig.height * 0.1,
                  right: -SizeConfig.width * 0.2,
                  child: FadeInUp(
                    duration: const Duration(milliseconds: 1500),
                    child: Container(
                      width: SizeConfig.width * 0.6,
                      height: SizeConfig.width * 0.6,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.03),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                Column(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: SizeConfig.width * 0.05,
                        ),
                        child: FadeInRight(
                          duration: const Duration(milliseconds: 800),
                          child: CustomTextButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                RouteNames.selectRoleScreen,
                              );
                            },
                            title: "Skip",
                            style: AppTextStyles.title16BlackBold.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) => cubit.updatePage(index),
                        itemCount: _pages.length,
                        itemBuilder: (context, index) {
                          return OnboardingPageItem(model: _pages[index]);
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.width * 0.08,
                      ),
                      child: Column(
                        children: [
                          FadeInUp(
                            duration: const Duration(milliseconds: 600),
                            delay: const Duration(milliseconds: 600),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                _pages.length,
                                (index) => AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  height: 8,
                                  width: cubit.currentIndex == index ? 24 : 8,
                                  decoration: BoxDecoration(
                                    color: cubit.currentIndex == index
                                        ? AppColors.primary
                                        : AppColors.primary.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: SizeConfig.height * 0.05),
                          FadeInUp(
                            duration: const Duration(milliseconds: 800),
                            delay: const Duration(milliseconds: 800),
                            child: CustomElevatedButton(
                              width: double.infinity,
                              height: SizeConfig.height * 0.07,
                              name: cubit.currentIndex == _pages.length - 1
                                  ? "Get Started"
                                  : "Next Step",
                              icon: Icons.arrow_forward,
                              onPressed: () {
                                if (cubit.currentIndex < _pages.length - 1) {
                                  _pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                } else {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    RouteNames.selectRoleScreen,
                                  );
                                }
                              },
                            ),
                          ),
                          SizedBox(height: SizeConfig.height * 0.05),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
