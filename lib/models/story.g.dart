// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Story _$StoryFromJson(Map<String, dynamic> json) => Story(
  id: (json['id'] as num).toInt(),
  by: json['by'] as String,
  score: (json['score'] as num).toInt(),
  time: (json['time'] as num).toInt(),
  title: json['title'] as String,
  type: json['type'] as String,
  url: json['url'] as String?,
  descendants: (json['descendants'] as num?)?.toInt(),
);

Map<String, dynamic> _$StoryToJson(Story instance) => <String, dynamic>{
  'id': instance.id,
  'by': instance.by,
  'score': instance.score,
  'time': instance.time,
  'title': instance.title,
  'type': instance.type,
  'url': instance.url,
  'descendants': instance.descendants,
};
