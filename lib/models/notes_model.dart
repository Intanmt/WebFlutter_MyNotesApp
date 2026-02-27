import 'package:hive/hive.dart';

part 'notes_model.g.dart';

@HiveType(typeId: 0)
class NotesModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool isImportant;

  @HiveField(2)
  DateTime createdAt;

  NotesModel({
    required this.title,
    this.isImportant = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
