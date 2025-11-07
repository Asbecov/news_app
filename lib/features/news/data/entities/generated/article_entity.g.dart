// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../article_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ArticleEntity _$ArticleEntityFromJson(Map<String, dynamic> json) =>
    ArticleEntity(
      author: json['author'] as String?,
      content: json['content'] as String?,
      description: json['description'] as String?,
      publishedAt: DateTime.parse(json['publishedAt'] as String),
      source: SourceEntity.fromJson(json['source'] as Map<String, dynamic>),
      title: json['title'] as String,
      url: json['url'] as String,
      urlToImage: json['urlToImage'] as String?,
    );

Map<String, dynamic> _$ArticleEntityToJson(ArticleEntity instance) =>
    <String, dynamic>{
      'author': instance.author,
      'content': instance.content,
      'description': instance.description,
      'publishedAt': instance.publishedAt.toIso8601String(),
      'source': instance.source,
      'title': instance.title,
      'url': instance.url,
      'urlToImage': instance.urlToImage,
    };
