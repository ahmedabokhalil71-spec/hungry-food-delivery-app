import 'package:food_app/features/orders/data/models/OrderItemModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class OrdersRemoteDataSource {
  Future<List<OrderItemModel>> getOrders();
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final SupabaseClient supabase;

  OrdersRemoteDataSourceImpl(this.supabase);

  @override
  Future<List<OrderItemModel>> getOrders() async {
    final userId = supabase.auth.currentUser!.id;

    final response = await supabase
        .from('order_items')
        .select('''
          id,
          order_id,
          product_id,
          product_name,
          product_image_url,
          quantity,
          orders!inner(user_id)
        ''')
        .eq('orders.user_id', userId);

    return (response as List)
        .map((item) => OrderItemModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
