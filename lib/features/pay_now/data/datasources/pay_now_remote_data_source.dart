// ignore_for_file: unused_local_variable

import 'package:food_app/features/pay_now/data/models/pay_now_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class PayNowRemoteDataSource {
  Future<void> payNow({required List<PayNowModel> items});
}

class PayNowRemoteDataSourceImpl implements PayNowRemoteDataSource {
  final SupabaseClient supabase;

  PayNowRemoteDataSourceImpl(this.supabase);

  @override
  Future<void> payNow({required List<PayNowModel> items}) async {
    final data = items.map((item) {
      final itemData = {
        'product_id': item.productId,
        'product_name': item.productName,
        'product_image_url': item.productImageUrl,
        'quantity': item.quantity,
      };
      return itemData;
    }).toList();
    try {
      final response = await supabase.rpc(
        'create_order_with_items',
        params: {
          'p_subtotal': 0,
          'p_delivery_fee': 0,
          'p_tax': 0,
          'p_total': 0,
          'p_items': data,
        },
      );
    } catch (e) {
      rethrow;
    }
  }
}
