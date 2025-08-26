import 'package:hive/hive.dart';
part 'card_model.g.dart';

@HiveType(typeId: 2)
class CardItem {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String listId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String? description;

  @HiveField(4)
  final String? imagePath;

  @HiveField(5)
  final String? audioPath;

  @HiveField(6)
  final DateTime createdAt;

  CardItem({
    required this.id,
    required this.listId,
    required this.title,
    this.description,
    this.imagePath,
    this.audioPath,
    required this.createdAt,
  });
}