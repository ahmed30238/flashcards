import 'package:hive/hive.dart';
part 'list_model.g.dart';

@HiveType(typeId: 1)
class AppList {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final String? description;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5) // إضافة حقل الصورة
  final String? imagePath;

  @HiveField(6) // إضافة حقل التسجيل الصوتي
  final String? audioPath;

  AppList({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    required this.createdAt,
    this.imagePath, // إضافة الباراميتر الجديد
    this.audioPath, // إضافة الباراميتر الجديد
  });
}