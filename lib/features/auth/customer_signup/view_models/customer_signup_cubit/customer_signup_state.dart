import 'dart:io';
import 'package:flutter/material.dart';

@immutable
abstract class CustomerSignupState {}

class CustomerSignupInitial extends CustomerSignupState {}

class CustomerSignupLoading extends CustomerSignupState {}

class CustomerSignupSuccess extends CustomerSignupState {
  final String message;
  CustomerSignupSuccess(this.message);
}

class CustomerSignupFailure extends CustomerSignupState {
  final String errMessage;
  CustomerSignupFailure(this.errMessage);
}

class CustomerSignupPasswordVisibilityChanged extends CustomerSignupState {
  final bool isVisible;
  CustomerSignupPasswordVisibilityChanged(this.isVisible);
}

class CustomerSignupTermsAcceptedChanged extends CustomerSignupState {
  final bool isHovered; // Actually accepted
  CustomerSignupTermsAcceptedChanged(this.isHovered);
}

class CustomerSignupProfilePhotoPicked extends CustomerSignupState {
  final File image;
  CustomerSignupProfilePhotoPicked(this.image);
}
