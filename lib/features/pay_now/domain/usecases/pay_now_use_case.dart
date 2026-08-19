// ignore_for_file: unused_local_variable

import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/pay_now/domain/entities/pay_now_entity.dart';
import 'package:food_app/features/pay_now/domain/repo/pay_now_repository.dart';

class PayNowUseCase {
  final PayNowRepository repository;

  PayNowUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required int orderId,
    required List<PayNowEntity> items,
  }) async {
    for (final item in items) {}

    final result = await repository.payNow(orderId: orderId, items: items);
    return result;
  }
}
