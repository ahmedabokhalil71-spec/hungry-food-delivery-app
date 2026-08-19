import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';

import '../entity/category_entity.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<CategoryEntity>>> getCategories();
}
