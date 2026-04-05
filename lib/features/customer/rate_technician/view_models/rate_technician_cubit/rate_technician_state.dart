import 'package:equatable/equatable.dart';

abstract class RateTechnicianState extends Equatable {
  const RateTechnicianState();

  @override
  List<Object?> get props => [];
}

class RateTechnicianInitial extends RateTechnicianState {
  const RateTechnicianInitial();
}

class RateTechnicianLoading extends RateTechnicianState {
  const RateTechnicianLoading();
}

class RateTechnicianSuccess extends RateTechnicianState {
  const RateTechnicianSuccess();
}

class RateTechnicianError extends RateTechnicianState {
  final String message;
  const RateTechnicianError(this.message);

  @override
  List<Object?> get props => [message];
}
