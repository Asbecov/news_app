import 'package:json_annotation/json_annotation.dart';
import 'package:news_app/features/news/domain/models/source.dart';

part 'generated/source_entity.g.dart';

@JsonSerializable()
class SourceEntity implements Source {
  @override
  final String? id;

  @override
  final String name;

  const SourceEntity({required this.id, required this.name});

  factory SourceEntity.fromJson(Map<String, dynamic> json) =>
      _$SourceEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SourceEntityToJson(this);

  @override
  List<Object?> get props => <Object?>[id, name];

  @override
  bool? get stringify => false;
}
