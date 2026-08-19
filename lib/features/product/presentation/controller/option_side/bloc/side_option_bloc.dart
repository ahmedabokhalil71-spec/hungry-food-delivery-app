import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/product/domain/entity/side_option_entity.dart';
import 'package:food_app/features/product/domain/usecase/get_side_options_use_case.dart';

import 'side_option_event.dart';
import 'side_option_state.dart';

class SideOptionBloc extends Bloc<SideOptionEvent, SideOptionState> {
  final GetSideOptionsUseCase getSideOptionsUseCase;

  SideOptionBloc(this.getSideOptionsUseCase) : super(SideOptionInitial()) {
    on<GetSideOptionsEvent>(_getSideOptions);
  }

  Future<void> _getSideOptions(
    GetSideOptionsEvent event,
    Emitter<SideOptionState> emit,
  ) async {
    emit(SideOptionLoading());

    final result = await getSideOptionsUseCase();

    result.fold(
      (failure) {
        emit(SideOptionFailure(failure.message));
      },
      (sideOptions) {
        emit(SideOptionSuccess(sideOptions.cast<SideOptionEntity>()));
      },
    );
  }
}
