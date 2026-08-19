import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:food_app/features/profile/data/models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();

  Future<ProfileModel> updateProfile({
    required String name,
    required String email,
    required String address,
    required String password,
    File? image,
  });
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final SupabaseClient supabase;

  ProfileRemoteDataSourceImpl(this.supabase);

  // ============================================================
  // Get Profile
  // ============================================================

  @override
  Future<ProfileModel> getProfile() async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final response = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .single();

    return ProfileModel.fromJson({...response, 'email': user.email ?? ''});
  }

  // ============================================================
  // Update Profile
  // ============================================================

  @override
  Future<ProfileModel> updateProfile({
    required String name,
    required String email,
    required String address,
    required String password,
    File? image,
  }) async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    // ============================================================
    // Upload Image
    // ============================================================

    String? imageUrl;

    if (image != null) {
      final exists = await image.exists();

      if (!exists) {
        throw Exception('Selected image does not exist');
      }

      final filePath =
          '${user.id}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabase.storage
          .from('profiles')
          .upload(
            filePath,
            image,
            fileOptions: const FileOptions(contentType: 'image/jpeg'),
          );

      imageUrl = supabase.storage.from('profiles').getPublicUrl(filePath);
    }

    // ============================================================
    // Update Auth
    // ============================================================

    await supabase.auth.updateUser(
      UserAttributes(
        email: email,
        password: password.isEmpty ? null : password,
      ),
    );

    // ============================================================
    // Update Database
    // ============================================================

    final data = <String, dynamic>{'name': name, 'address': address};

    if (imageUrl != null) {
      data['avatar_url'] = imageUrl;
    }

    final response = await supabase
        .from('profiles')
        .update(data)
        .eq('id', user.id)
        .select()
        .single();

    return ProfileModel.fromJson({...response, 'email': email});
  }
}
