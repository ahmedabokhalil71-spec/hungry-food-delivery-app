import 'package:equatable/equatable.dart';

abstract class ToppingEvent extends Equatable {
  const ToppingEvent();

  @override
  List<Object?> get props => [];
}

class GetToppingsEvent extends ToppingEvent {
  const GetToppingsEvent();
}
