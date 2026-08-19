import 'package:equatable/equatable.dart';

abstract class PayNowState extends Equatable {
  const PayNowState();

  @override
  List<Object?> get props => [];
}

class PayNowInitial extends PayNowState {}

class PayNowLoading extends PayNowState {}

class PayNowSuccess extends PayNowState {}

class PayNowFailure extends PayNowState {
  final String message;

  const PayNowFailure(this.message);

  @override
  List<Object?> get props => [message];
}
