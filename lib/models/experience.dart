import 'package:json_annotation/json_annotation.dart';
part 'experience.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.name,
    required this.description,
    required this.startedAt,
    required this.endedAt,
    required this.category,
    this.thumbnail = '',
    this.id,
  });

  factory Experience.fromJson(Map<String, dynamic> json) => _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String name;
  final String description;
  final String startedAt;
  final String endedAt;
  final String category;
  @JsonKey(defaultValue: '')
  final String thumbnail;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
