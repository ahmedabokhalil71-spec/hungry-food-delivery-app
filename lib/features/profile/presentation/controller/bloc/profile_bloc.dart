import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_app/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:food_app/features/profile/domain/usecases/update_profile_use_case.dart';

import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;

  ProfileBloc({
    required this.getProfileUseCase,
    required this.updateProfileUseCase,
  }) : super(ProfileInitial()) {
    on<GetProfileEvent>(_getProfile);

    on<UpdateProfileEvent>(_updateProfile);
  }

  Future<void> _getProfile(
    GetProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await getProfileUseCase();

    result.fold(
      (failure) {
        emit(ProfileFailure(failure.message));
      },
      (profile) {
        emit(ProfileSuccess(profile));
      },
    );
  }

  Future<void> _updateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await updateProfileUseCase(
      name: event.name,
      email: event.email,
      address: event.address,
      password: event.password,
      image: event.image,
    );

    result.fold(
      (failure) {
        emit(ProfileFailure(failure.message));
      },
      (profile) {
        emit(ProfileSuccess(profile));
      },
    );
  }
}
