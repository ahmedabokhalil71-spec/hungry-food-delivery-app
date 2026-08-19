import 'package:food_app/features/product/data/models/cart_item_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class CartRemoteDataSource {
  Future<void> addToCart(CartItemModel cartItem);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final SupabaseClient supabase;

  CartRemoteDataSourceImpl(this.supabase);

  @override
  Future<void> addToCart(CartItemModel cartItem) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception('User not logged in');
      }
      final cart = await supabase
          .from('carts')
          .select('id')
          .eq('user_id', user.id)
          .maybeSingle();

      if (cart == null) {
        throw Exception('Cart not found');
      }

      final cartId = cart['id'];
      final existingItem = await supabase
          .from('cart_items')
          .select('id, quantity')
          .eq('cart_id', cartId)
          .eq('product_id', cartItem.productId)
          .maybeSingle();
      if (existingItem != null) {
        final itemId = existingItem['id'];
        final currentQuantity = existingItem['quantity'] as int;

        await supabase
            .from('cart_items')
            .update({'quantity': currentQuantity + 1})
            .eq('id', itemId);

        return;
      }
      await supabase.from('cart_items').insert({
        'cart_id': cartId,
        'product_id': cartItem.productId,
        'product_name': cartItem.productName,
        'product_image': cartItem.productImage,
        'topping_ids': cartItem.toppingIds,
        'side_option_ids': cartItem.sideOptionIds,
        'quantity': 1,
      });
    } catch (e) {
      rethrow;
    }
  }
}
