import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_fix/core/enums/specialty.dart';
import 'all_categories_state.dart';

class AllCategoriesCubit extends Cubit<AllCategoriesState> {
  AllCategoriesCubit() : super(AllCategoriesInitial());

  void loadCategories() {
    emit(AllCategoriesLoading());
    try {
      final categories = Specialty.values;
      emit(AllCategoriesLoaded(categories));
    } catch (e) {
      emit(AllCategoriesError("Failed to load categories"));
    }
  }
}
