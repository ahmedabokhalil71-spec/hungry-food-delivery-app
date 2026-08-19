import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/pay_now/domain/entities/pay_now_entity.dart';

abstract class PayNowRepository {
  Future<Either<Failure, void>> payNow({
    required int orderId,
    required List<PayNowEntity> items,
  });
}
