import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/domain/entity/side_option_entity.dart';
import '../repo/side_option_repository.dart';

class GetSideOptionsUseCase {
  final SideOptionRepository repository;

  GetSideOptionsUseCase(this.repository);

  Future<Either<Failure, List<SideOptionEntity>>> call() {
    return repository.getSideOptions();
  }
}
