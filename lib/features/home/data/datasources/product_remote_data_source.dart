import 'package:food_app/core/error/exceptions.dart';
import 'package:food_app/features/home/data/models/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();

  Future<List<ProductModel>> getProductsByCategory(int categoryId);

  Future<List<ProductModel>> searchProducts(String query);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final SupabaseClient supabase;

  ProductRemoteDataSourceImpl(this.supabase);

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await supabase
          .from('products')
          .select(
            'id, name, description, price, image_url, category_id, rating',
          )
          .order('id');

      return (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(int categoryId) async {
    try {
      final response = await supabase
          .from('products')
          .select(
            'id, name, description, price, image_url, category_id, rating',
          )
          .eq('category_id', categoryId)
          .order('id');

      return (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await supabase
          .from('products')
          .select(
            'id, name, description, price, image_url, category_id, rating',
          )
          .ilike('name', '%$query%')
          .order('id');

      return (response as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
