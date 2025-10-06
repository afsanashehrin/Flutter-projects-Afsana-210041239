import 'package:json_annotation/json_annotation.dart';
part 'story.g.dart';

@JsonSerializable()
class Story {
  final int id;
  final String by;
  final int score;
  final int time;
  final String title;
  final String type;
  final String? url;
  final int? descendants;

  Story({
    required this.id,
    required this.by,
    required this.score,
    required this.time,
    required this.title,
    required this.type,
    this.url,
    this.descendants,
  });

  factory Story.fromJson(Map<String, dynamic> json) => _$StoryFromJson(json);
  Map<String, dynamic> toJson() => _$StoryToJson(this);
}
