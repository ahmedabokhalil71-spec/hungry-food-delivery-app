import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/exceptions.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/home/data/datasources/category_remote_data_source.dart';
import 'package:food_app/features/home/domain/entity/category_entity.dart';
import 'package:food_app/features/home/domain/repo/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource;

  CategoryRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<CategoryEntity>>> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();

      return Right(categories);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
