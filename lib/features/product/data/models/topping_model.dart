import '../../domain/entity/topping_entity.dart';

class ToppingModel extends ToppingEntity {
  const ToppingModel({
    required super.id,
    required super.name,
    required super.imageUrl,
  });

  factory ToppingModel.fromJson(Map<String, dynamic> json) {
    return ToppingModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'image': imageUrl};
  }
}
