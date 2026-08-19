import 'package:food_app/features/product/data/models/side_options_models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class SideOptionRemoteDataSource {
  Future<List<SideOptionsModels>> getSideOptions();
}

class SideOptionRemoteDataSourceImpl implements SideOptionRemoteDataSource {
  final SupabaseClient supabase;

  SideOptionRemoteDataSourceImpl(this.supabase);

  @override
  Future<List<SideOptionsModels>> getSideOptions() async {
    final response = await supabase.from('side_options').select();
    final sideOptions = response
        .map((json) => SideOptionsModels.fromJson(json))
        .toList();
    return sideOptions;
  }
}
