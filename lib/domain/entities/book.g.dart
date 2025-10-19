// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BookImpl _$$BookImplFromJson(Map<String, dynamic> json) => _$BookImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  authors:
      (json['authors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  description: json['description'] as String? ?? '',
  thumbnailUrl: json['thumbnailUrl'] as String?,
  publisher: json['publisher'] as String?,
  publishedDate: json['publishedDate'] as String?,
);

Map<String, dynamic> _$$BookImplToJson(_$BookImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'authors': instance.authors,
      'description': instance.description,
      'thumbnailUrl': instance.thumbnailUrl,
      'publisher': instance.publisher,
      'publishedDate': instance.publishedDate,
    };
