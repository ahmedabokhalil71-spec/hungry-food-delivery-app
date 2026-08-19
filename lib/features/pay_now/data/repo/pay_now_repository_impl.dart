// ignore_for_file: unused_local_variable

import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/pay_now/data/datasources/pay_now_remote_data_source.dart';
import 'package:food_app/features/pay_now/data/models/pay_now_model.dart';
import 'package:food_app/features/pay_now/domain/entities/pay_now_entity.dart';
import 'package:food_app/features/pay_now/domain/repo/pay_now_repository.dart';

class PayNowRepositoryImpl implements PayNowRepository {
  final PayNowRemoteDataSource remoteDataSource;

  PayNowRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> payNow({
    required int orderId,
    required List<PayNowEntity> items,
  }) async {
    try {
      final models = items.map((item) {
        return PayNowModel(
          id: 0,
          orderId: orderId,
          productId: item.productId,
          productName: item.productName,
          productImageUrl: item.productImageUrl,
          quantity: item.quantity,
        );
      }).toList();
      for (final model in models) {}
      await remoteDataSource.payNow(items: models);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
