import 'package:equatable/equatable.dart';

class SideOptionEntity extends Equatable {
  final int id;
  final String name;
  final String imageUrl;

  const SideOptionEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, imageUrl];
}
