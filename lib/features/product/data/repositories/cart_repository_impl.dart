import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/exceptions.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/data/datasources/cart_remote_data_source.dart';
import 'package:food_app/features/product/data/models/cart_item_model.dart';
import 'package:food_app/features/product/domain/entity/cart_item_entity.dart';
import 'package:food_app/features/product/domain/repo/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> addToCart(CartItemEntity cartItem) async {
    try {
      final cartItemModel = CartItemModel(
        productId: cartItem.productId,
        productName: cartItem.productName,
        productImage: cartItem.productImage,
        toppingIds: cartItem.toppingIds,
        sideOptionIds: cartItem.sideOptionIds,
      );
      await remoteDataSource.addToCart(cartItemModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
