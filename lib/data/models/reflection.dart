import 'package:hive/hive.dart';

part 'reflection.g.dart';

@HiveType(typeId: 1)
class Reflection {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final DateTime timestamp;
  
  @HiveField(2)
  final String ambienceTitle;
  
  @HiveField(3)
  final String mood;
  
  @HiveField(4)
  final String journalText;

  Reflection({
    required this.id,
    required this.timestamp,
    required this.ambienceTitle,
    required this.mood,
    required this.journalText,
  });
}
