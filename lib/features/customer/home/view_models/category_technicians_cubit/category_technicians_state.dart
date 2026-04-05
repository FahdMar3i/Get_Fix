import 'package:get_fix/features/customer/home/models/technician_model.dart';

abstract class CategoryTechniciansState {}

class CategoryTechniciansInitial extends CategoryTechniciansState {}

class CategoryTechniciansLoading extends CategoryTechniciansState {}

class CategoryTechniciansLoaded extends CategoryTechniciansState {
  final List<TechnicianModel> technicians;
  CategoryTechniciansLoaded(this.technicians);
}

class CategoryTechniciansError extends CategoryTechniciansState {
  final String message;
  CategoryTechniciansError(this.message);
}
