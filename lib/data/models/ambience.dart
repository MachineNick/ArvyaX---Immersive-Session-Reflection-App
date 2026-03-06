import 'package:hive/hive.dart';

part 'ambience.g.dart';

@HiveType(typeId: 0)
class Ambience {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String title;
  
  @HiveField(2)
  final String tag;
  
  @HiveField(3)
  final int duration;
  
  @HiveField(4)
  final String description;
  
  @HiveField(5)
  final String thumbnail;
  
  @HiveField(6)
  final String audioFile;
  
  @HiveField(7)
  final List<String> sensoryRecipe;

  Ambience({
    required this.id,
    required this.title,
    required this.tag,
    required this.duration,
    required this.description,
    required this.thumbnail,
    required this.audioFile,
    required this.sensoryRecipe,
  });

  factory Ambience.fromJson(Map<String, dynamic> json) => Ambience(
    id: json['id'],
    title: json['title'],
    tag: json['tag'],
    duration: json['duration'],
    description: json['description'],
    thumbnail: json['thumbnail'],
    audioFile: json['audioFile'],
    sensoryRecipe: List<String>.from(json['sensoryRecipe']),
  );
}
