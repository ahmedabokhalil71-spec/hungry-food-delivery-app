import 'package:food_app/features/product/data/models/topping_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class ToppingRemoteDataSource {
  Future<List<ToppingModel>> getToppings();
}

class ToppingRemoteDataSourceImpl implements ToppingRemoteDataSource {
  final SupabaseClient supabase;

  ToppingRemoteDataSourceImpl(this.supabase);

  @override
  Future<List<ToppingModel>> getToppings() async {
    final response = await supabase.from('toppings').select();
    final toppings = (response as List)
        .map((json) => ToppingModel.fromJson(json))
        .toList();

    return toppings;
  }
}
