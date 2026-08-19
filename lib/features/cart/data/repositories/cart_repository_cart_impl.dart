import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/cart/data/datasources/cart_remote_data_source_cart.dart';
import 'package:food_app/features/cart/domain/entity/cart_item_entity.dart';
import 'package:food_app/features/cart/domain/repo/cart_repository_cart.dart';

class CartRepositoryCartImpl implements CartRepositoryCart {
  final CartRemoteDataSourceCart remoteDataSource;

  CartRepositoryCartImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<CartItemEntityCart>>> getCartItems() async {
    try {
      final result = await remoteDataSource.getCartItems();

      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
