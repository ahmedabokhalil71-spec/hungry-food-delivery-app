import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/home/domain/entity/ProductEntity.dart';
import 'package:food_app/features/home/domain/repo/product_repository.dart';

class GetProductsByCategoryUseCase {
  final ProductRepository repository;

  GetProductsByCategoryUseCase(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call(int categoryId) async {
    return await repository.getProductsByCategory(categoryId);
  }
}
