import 'package:equatable/equatable.dart';
import 'package:food_app/features/product/domain/entity/side_option_entity.dart';

abstract class SideOptionState extends Equatable {
  const SideOptionState();

  @override
  List<Object?> get props => [];
}

class SideOptionInitial extends SideOptionState {}

class SideOptionLoading extends SideOptionState {}

class SideOptionSuccess extends SideOptionState {
  final List<SideOptionEntity> sideOptions;

  const SideOptionSuccess(this.sideOptions);

  @override
  List<Object?> get props => [sideOptions];
}

class SideOptionFailure extends SideOptionState {
  final String message;

  const SideOptionFailure(this.message);

  @override
  List<Object?> get props => [message];
}
