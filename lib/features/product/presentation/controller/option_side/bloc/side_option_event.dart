import 'package:equatable/equatable.dart';

abstract class SideOptionEvent extends Equatable {
  const SideOptionEvent();

  @override
  List<Object?> get props => [];
}

class GetSideOptionsEvent extends SideOptionEvent {
  const GetSideOptionsEvent();
}
