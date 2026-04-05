import 'package:get_fix/features/customer/home/models/category_model.dart';
import 'package:get_fix/features/customer/home/models/technician_model.dart';

abstract class CustomerHomeState {}

class CustomerHomeInitial extends CustomerHomeState {}

class CustomerHomeLoading extends CustomerHomeState {}

class CustomerHomeLoaded extends CustomerHomeState {
  final List<CategoryModel> categories;
  final List<TechnicianModel> nearbyTechnicians;
  final String userName;
  final String? userImageUrl;

  CustomerHomeLoaded({
    required this.categories,
    required this.nearbyTechnicians,
    required this.userName,
    this.userImageUrl,
  });
}

class CustomerHomeError extends CustomerHomeState {
  final String message;

  CustomerHomeError(this.message);
}
