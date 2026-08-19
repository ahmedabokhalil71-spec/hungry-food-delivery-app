import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/home/domain/usecase/get_products_by_category_usecase.dart';
import 'package:food_app/features/home/domain/usecase/get_products_use_case.dart';
import 'package:food_app/features/home/domain/usecase/search_products_use_case.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_event.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProductsUseCase;
  final GetProductsByCategoryUseCase getProductsByCategoryUseCase;
  final SearchProductsUseCase searchProductsUseCase;

  ProductBloc({
    required this.getProductsUseCase,
    required this.getProductsByCategoryUseCase,
    required this.searchProductsUseCase,
  }) : super(ProductInitial()) {
    on<GetProductsEvent>(_getProducts);
    on<SearchProductsEvent>(_searchProducts);
    on<GetProductsByCategoryEvent>(_getProductsByCategory);
  }

  Future<void> _getProducts(
    GetProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());

    final result = await getProductsUseCase();

    result.fold(
      (failure) {
        emit(ProductFailure(failure.message));
      },
      (products) {
        emit(ProductSuccess(products));
      },
    );
  }

  Future<void> _searchProducts(
    SearchProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    // لو البحث فاضي نرجع كل المنتجات
    if (event.query.trim().isEmpty) {
      add(const GetProductsEvent());
      return;
    }

    emit(ProductLoading());

    final result = await searchProductsUseCase(event.query.trim());

    result.fold(
      (failure) {
        emit(ProductFailure(failure.message));
      },
      (products) {
        emit(ProductSuccess(products));
      },
    );
  }

  Future<void> _getProductsByCategory(
    GetProductsByCategoryEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());

    final result = await getProductsByCategoryUseCase(event.categoryId);

    result.fold(
      (failure) {
        emit(ProductFailure(failure.message));
      },
      (products) {
        emit(ProductSuccess(products));
      },
    );
  }
}
