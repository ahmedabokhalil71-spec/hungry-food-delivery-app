import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/domain/entity/side_option_entity.dart';

abstract class SideOptionRepository {
  Future<Either<Failure, List<SideOptionEntity>>> getSideOptions();
}
