import 'package:flutter/material.dart';
import 'package:get_fix/core/app_route/route_names.dart';
import 'package:get_fix/features/customer/profile/views/screens/customer_profile_screen.dart';
import 'package:get_fix/features/auth/customer_signup/views/screens/customer_signup_screen.dart';
import 'package:get_fix/features/auth/login/views/screens/login_screen.dart';
import 'package:get_fix/features/auth/select_role/views/screens/select_role_screen.dart';
import 'package:get_fix/features/auth/technician_signup/views/screens/technician_signup_screen.dart';
import 'package:get_fix/features/home/technician_home/views/screens/technician_profile_screen.dart';
import 'package:get_fix/features/home/technician_home/views/screens/technician_earnings_screen.dart';
import 'package:get_fix/features/home/technician_home/views/screens/job_progress_screen.dart';
import 'package:get_fix/features/home/technician_home/views/screens/job_details_screen.dart';
import 'package:get_fix/features/home/technician_home/views/screens/technician_home_screen.dart';
import 'package:get_fix/features/home/technician_home/views/screens/technician_messages_screen.dart';
import 'package:get_fix/features/onboarding/views/screens/onboarding_screen.dart';
import 'package:get_fix/features/splash/views/screens/splash_screen.dart';
// Customer imports
import 'package:get_fix/features/customer/home/views/screens/category_technicians_screen.dart';
import 'package:get_fix/features/customer/service_request/views/screens/service_request_screen.dart';
import 'package:get_fix/features/customer/request_status/views/screens/request_status_screen.dart';
import 'package:get_fix/features/customer/technician_tracking/views/screens/technician_en_route_screen.dart';
import 'package:get_fix/features/customer/job_completed/models/job_completed_model.dart';
import 'package:get_fix/features/customer/job_completed/views/screens/job_completed_screen.dart';
import 'package:get_fix/features/customer/technician_profile/views/screens/technician_profile_screen.dart';
import 'package:get_fix/features/customer/bookings/views/screens/bookings_screen.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';
import 'package:get_fix/features/customer/home/views/screens/all_categories_screen.dart';
import 'package:get_fix/features/customer/main/views/screens/customer_main_screen.dart';
import 'package:get_fix/features/customer/request_status/models/request_details_model.dart';
import 'package:get_fix/features/home/technician_home/models/job_model.dart';
import 'package:get_fix/features/chat/models/chat_room_model.dart';
import 'package:get_fix/features/customer/rate_technician/views/screens/rate_technician_screen.dart';
import 'package:get_fix/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:get_fix/features/chat/views/screens/chat_details_screen.dart';
import 'package:get_fix/features/home/technician_home/view_models/technician_home_cubit/technician_home_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes = {
    RouteNames.splashScreen: (context) => const SplashScreen(),
    RouteNames.onBoardingScreen: (context) => const OnboardingScreen(),
    RouteNames.selectRoleScreen: (context) => const SelectRoleScreen(),
    RouteNames.signInScreen: (context) => const LoginScreen(),
    RouteNames.customerSignUpScreen: (context) => const CustomerSignupScreen(),
    RouteNames.technicianSignUpScreen: (context) =>
        const TechnicianSignupScreen(),
    RouteNames.technicianHomeScreen: (context) => const TechnicianHomeScreen(),
    RouteNames.technicianProfileScreen: (context) =>
        const TechnicianProfileScreen(),
    RouteNames.technicianEarningsScreen: (context) =>
        const TechnicianEarningsScreen(),
    RouteNames.technicianMessagesScreen: (context) => 
        const TechnicianMessagesScreen(),
    // Customer routes
    RouteNames.customerHomeScreen: (context) => const CustomerMainScreen(),
    RouteNames.customerProfileScreen: (context) => const CustomerProfileScreen(),
    RouteNames.allCategoriesScreen: (context) => const AllCategoriesScreen(),
  };

  /// Routes that require arguments — use [onGenerateRoute] in MaterialApp.
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.jobDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>;
        final job = args['job'] as JobModel;
        final cubit = args['cubit'] as TechnicianHomeCubit;
        return MaterialPageRoute(
          builder: (ctx) => JobDetailsScreen(job: job, cubit: cubit),
        );
      case RouteNames.jobProgressScreen:
        final args = settings.arguments as Map<String, dynamic>;
        final job = args['job'] as JobModel;
        final cubit = args['cubit'] as TechnicianHomeCubit;
        return MaterialPageRoute(
          builder: (ctx) => JobProgressScreen(job: job, cubit: cubit),
        );
      case RouteNames.jobCompletedScreen:
        final job = settings.arguments as JobCompletedModel;
        return MaterialPageRoute(
          builder: (_) => JobCompletedScreen(job: job),
        );
      case RouteNames.customerTechnicianProfileScreen:
        final tech = settings.arguments as TechnicianModel;
        return MaterialPageRoute(
          builder: (_) => CustomerTechnicianProfileScreen(technician: tech),
        );
      case RouteNames.serviceRequestScreen:
        final tech = settings.arguments as TechnicianModel?;
        return MaterialPageRoute(
          builder: (_) => ServiceRequestScreen(technician: tech),
        );
      case RouteNames.requestStatusScreen:
        final requestId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => RequestStatusScreen(requestId: requestId),
        );
      case RouteNames.technicianTrackingScreen:
        final details = settings.arguments as RequestDetailsModel;
        return MaterialPageRoute(
          builder: (_) => TechnicianEnRouteScreen(details: details),
        );
      case RouteNames.chatDetailScreen:
        final chatRoom = settings.arguments as ChatRoomModel;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => ChatCubit(),
            child: ChatDetailScreen(chatRoom: chatRoom),
          ),
        );
      case RouteNames.categoryTechniciansScreen:
        final categoryTitle = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => CategoryTechniciansScreen(categoryTitle: categoryTitle),
        );
      case RouteNames.customerBookingsScreen:
        return MaterialPageRoute(
          builder: (context) => const BookingsScreen(),
        );
      case RouteNames.rateTechnicianScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => RateTechnicianScreen(
            technicianName: args['technicianName'] as String,
            technicianImage: args['technicianImage'] as String,
            technicianId: args['technicianId'] as String,
            requestId: args['requestId'] as String,
          ),
        );
      default:
        return null; // fall back to routes map
    }
  }
}
