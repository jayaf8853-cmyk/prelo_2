import 'package:hive/hive.dart';

part 'item_model.g.dart';

@HiveType(typeId: 0)
class ItemModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String category;

  @HiveField(3)
  String status; // 'Available', 'Requested', 'Donated'

  @HiveField(4)
  String condition; // 'Good', 'Like New', etc.

  @HiveField(5)
  String location;

  @HiveField(6)
  String dateAdded;

  @HiveField(7)
  int views;

  @HiveField(8)
  String? imagePath; // Opsional: placeholder gambar

  ItemModel({
    required this.id,
    required this.name,
    required this.category,
    required this.status,
    required this.condition,
    required this.location,
    required this.dateAdded,
    required this.views,
    this.imagePath,
  });
}