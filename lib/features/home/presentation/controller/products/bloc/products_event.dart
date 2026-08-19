import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class GetProductsEvent extends ProductEvent {
  const GetProductsEvent();
}

class GetProductsByCategoryEvent extends ProductEvent {
  final int categoryId;

  const GetProductsByCategoryEvent(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

// =========================
// Search Products
// =========================

class SearchProductsEvent extends ProductEvent {
  final String query;

  const SearchProductsEvent(this.query);

  @override
  List<Object?> get props => [query];
}
