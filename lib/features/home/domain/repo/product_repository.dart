import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/home/domain/entity/ProductEntity.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> getProducts();
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(
    int categoryId,
  );
  Future<Either<Failure, List<ProductEntity>>> searchProducts(String query);
}
