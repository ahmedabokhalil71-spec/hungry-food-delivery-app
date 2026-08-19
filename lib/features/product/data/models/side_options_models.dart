import 'package:food_app/features/product/domain/entity/side_option_entity.dart';

class SideOptionsModels extends SideOptionEntity {
  const SideOptionsModels({
    required super.id,
    required super.name,
    required super.imageUrl,
  });

  factory SideOptionsModels.fromJson(Map<String, dynamic> json) {
    return SideOptionsModels(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'image_url': imageUrl};
  }
}
