import 'package:json_annotation/json_annotation.dart';
import 'package:news_app/features/news/data/entities/source_entity.dart';
import 'package:news_app/features/news/domain/models/article.dart';

part "generated/article_entity.g.dart";

@JsonSerializable()
class ArticleEntity implements Article {
  @override
  final String? author;

  @override
  final String? content;

  @override
  final String? description;

  @override
  final DateTime publishedAt;

  @override
  final SourceEntity source;

  @override
  final String title;

  @override
  final String url;

  @override
  final String? urlToImage;

  const ArticleEntity({
    required this.author,
    required this.content,
    required this.description,
    required this.publishedAt,
    required this.source,
    required this.title,
    required this.url,
    required this.urlToImage,
  });

  factory ArticleEntity.fromJson(Map<String, dynamic> json) =>
      _$ArticleEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ArticleEntityToJson(this);

  @override
  List<Object?> get props => <Object?>[
    author,
    content,
    description,
    publishedAt,
    source,
    title,
    url,
    urlToImage,
  ];

  @override
  bool? get stringify => false;
}
