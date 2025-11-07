import 'package:json_annotation/json_annotation.dart';
import 'package:news_app/features/news/data/entities/article_entity.dart';

part 'generated/api_response.g.dart';

@JsonSerializable()
class ApiResponse {
  final List<ArticleEntity> articles;
  final int totalResults;

  const ApiResponse({required this.articles, required this.totalResults});

  factory ApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);
}
