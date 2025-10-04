import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'notemodel.g.dart';

@HiveType(typeId: 0)
class Notemodel {
  @HiveField(0)
  String title;
  @HiveField(1)
  String description;
  @HiveField(2)
  String date;
  @HiveField(3)
  bool isFav;

  Notemodel({
    required this.title,
    required this.description,
    this.date = '',
    this.isFav = false,
  });
}
