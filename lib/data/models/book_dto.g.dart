// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BooksResponseImpl _$$BooksResponseImplFromJson(Map<String, dynamic> json) =>
    _$BooksResponseImpl(
      kind: json['kind'] as String?,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => BookDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      totalItems: (json['totalItems'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$BooksResponseImplToJson(_$BooksResponseImpl instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'items': instance.items,
      'totalItems': instance.totalItems,
    };

_$BookDtoImpl _$$BookDtoImplFromJson(Map<String, dynamic> json) =>
    _$BookDtoImpl(
      id: json['id'] as String,
      kind: json['kind'] as String?,
      etag: json['etag'] as String?,
      volumeInfo: VolumeInfo.fromJson(
        json['volumeInfo'] as Map<String, dynamic>,
      ),
      selfLink: json['selfLink'] as String?,
    );

Map<String, dynamic> _$$BookDtoImplToJson(_$BookDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'etag': instance.etag,
      'volumeInfo': instance.volumeInfo,
      'selfLink': instance.selfLink,
    };

_$VolumeInfoImpl _$$VolumeInfoImplFromJson(Map<String, dynamic> json) =>
    _$VolumeInfoImpl(
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      authors:
          (json['authors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      description: json['description'] as String? ?? '',
      publisher: json['publisher'] as String?,
      publishedDate: json['publishedDate'] as String?,
      imageLinks: json['imageLinks'] == null
          ? null
          : ImageLinks.fromJson(json['imageLinks'] as Map<String, dynamic>),
      pageCount: (json['pageCount'] as num?)?.toInt(),
      language: json['language'] as String?,
    );

Map<String, dynamic> _$$VolumeInfoImplToJson(_$VolumeInfoImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subtitle': instance.subtitle,
      'authors': instance.authors,
      'description': instance.description,
      'publisher': instance.publisher,
      'publishedDate': instance.publishedDate,
      'imageLinks': instance.imageLinks,
      'pageCount': instance.pageCount,
      'language': instance.language,
    };

_$ImageLinksImpl _$$ImageLinksImplFromJson(Map<String, dynamic> json) =>
    _$ImageLinksImpl(
      smallThumbnail: json['smallThumbnail'] as String?,
      thumbnail: json['thumbnail'] as String?,
    );

Map<String, dynamic> _$$ImageLinksImplToJson(_$ImageLinksImpl instance) =>
    <String, dynamic>{
      'smallThumbnail': instance.smallThumbnail,
      'thumbnail': instance.thumbnail,
    };
