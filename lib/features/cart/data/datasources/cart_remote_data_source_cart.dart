// import 'package:food_app/features/cart/data/models/cart_item_model_cart.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// abstract class CartRemoteDataSourceCart {
//   Future<List<CartItemModelCart>> getCartItems();
// }

// class CartRemoteDataSourceCartImpl implements CartRemoteDataSourceCart {
//   final SupabaseClient supabase;

//   CartRemoteDataSourceCartImpl({required this.supabase});

//   @override
//   Future<List<CartItemModelCart>> getCartItems() async {
//     final response = await supabase.from('cart_items').select();

//     return (response as List)
//         .map((item) => CartItemModelCart.fromJson(item as Map<String, dynamic>))
//         .toList();
//   }
// }
import 'package:food_app/features/cart/data/models/cart_item_model_cart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class CartRemoteDataSourceCart {
  Future<List<CartItemModelCart>> getCartItems();
}

class CartRemoteDataSourceCartImpl implements CartRemoteDataSourceCart {
  final SupabaseClient supabase;

  CartRemoteDataSourceCartImpl({required this.supabase});

  @override
  Future<List<CartItemModelCart>> getCartItems() async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    // Get current user's cart
    final cartResponse = await supabase
        .from('carts')
        .select('id')
        .eq('user_id', user.id)
        .maybeSingle();

    if (cartResponse == null) {
      return [];
    }

    final cartId = cartResponse['id'] as int;

    // Get cart items
    final response = await supabase
        .from('cart_items')
        .select()
        .eq('cart_id', cartId);

    final cartItems = (response as List)
        .map((item) => CartItemModelCart.fromJson(item as Map<String, dynamic>))
        .toList();

    return cartItems;
  }
}
