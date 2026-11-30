import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio experience synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.category,
    required this.description,
    this.thumbnail = '',
    this.endedAt,
    this.id,
    this.categoryDisplay = '',
    this.starCount = 0,
  });

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      id: json['id']?.toString(),
      title: (json['title'] ?? '') as String,
      category: (json['category'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      thumbnail: (json['thumbnail'] ?? '') as String,
      endedAt: json['ended_at'] as String?,
      categoryDisplay: (json['category_display'] ?? '') as String,
      starCount: (json['star_count'] ?? 0) as int,
    );
  }

  @JsonKey(includeToJson: false)
  final String? id;

  final String title;
  final String category;
  final String description;

  @JsonKey(defaultValue: '')
  final String thumbnail;

  final String? endedAt;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryDisplay;

  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
