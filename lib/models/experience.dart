import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

// Portfolio experience synchronized with the Django REST Framework API
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.category,
    required this.description,
    this.thumbnail = '',
    this.endedAt,
    this.id,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;
  final String category;
  final String description;

  @JsonKey(defaultValue: '')
  final String thumbnail;

  final String? endedAt;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}