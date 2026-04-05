import 'package:get_fix/core/enums/specialty.dart';

abstract class AllCategoriesState {}

class AllCategoriesInitial extends AllCategoriesState {}

class AllCategoriesLoading extends AllCategoriesState {}

class AllCategoriesLoaded extends AllCategoriesState {
  final List<Specialty> categories;
  AllCategoriesLoaded(this.categories);
}

class AllCategoriesError extends AllCategoriesState {
  final String message;
  AllCategoriesError(this.message);
}
