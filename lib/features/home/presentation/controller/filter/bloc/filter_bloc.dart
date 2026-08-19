import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/home/domain/usecase/get_categories_use_case.dart';
import 'package:food_app/features/home/presentation/controller/filter/bloc/filter_event.dart';
import 'package:food_app/features/home/presentation/controller/filter/bloc/filter_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetCategoriesUseCase getCategoriesUseCase;

  CategoryBloc(this.getCategoriesUseCase) : super(CategoryInitial()) {
    on<GetCategoriesEvent>(_getCategories);
  }

  Future<void> _getCategories(
    GetCategoriesEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());

    final result = await getCategoriesUseCase();

    result.fold(
      (failure) {
        emit(CategoryFailure(failure.message));
      },
      (categories) {
        emit(CategorySuccess(categories));
      },
    );
  }
}
