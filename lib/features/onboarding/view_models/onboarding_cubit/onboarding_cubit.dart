import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingInitial());

  int currentIndex = 0;

  void updatePage(int index) {
    currentIndex = index;
    emit(OnboardingPageChanged(index));
  }
}
