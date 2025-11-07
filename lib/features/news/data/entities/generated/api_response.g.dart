// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse _$ApiResponseFromJson(Map<String, dynamic> json) => ApiResponse(
  articles: (json['articles'] as List<dynamic>)
      .map((e) => ArticleEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalResults: (json['totalResults'] as num).toInt(),
);

Map<String, dynamic> _$ApiResponseToJson(ApiResponse instance) =>
    <String, dynamic>{
      'articles': instance.articles,
      'totalResults': instance.totalResults,
    };
