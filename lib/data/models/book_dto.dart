import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_dto.freezed.dart';
part 'book_dto.g.dart';

@freezed
class BooksResponse with _$BooksResponse {
  const factory BooksResponse({
    String? kind,
    @Default([]) List<BookDto> items,
    int? totalItems,
  }) = _BooksResponse;

  factory BooksResponse.fromJson(Map<String, dynamic> json) =>
      _$BooksResponseFromJson(json);
}

@freezed
class BookDto with _$BookDto {
  const factory BookDto({
    required String id,
    String? kind,
    String? etag,
    required VolumeInfo volumeInfo,
    String? selfLink,
  }) = _BookDto;

  factory BookDto.fromJson(Map<String, dynamic> json) =>
      _$BookDtoFromJson(json);
}

@freezed
class VolumeInfo with _$VolumeInfo {
  const factory VolumeInfo({
    String? title,
    String? subtitle,
    @Default([]) List<String> authors,
    @Default('') String description,
    String? publisher,
    String? publishedDate,
    ImageLinks? imageLinks,
    int? pageCount,
    String? language,
  }) = _VolumeInfo;

  factory VolumeInfo.fromJson(Map<String, dynamic> json) =>
      _$VolumeInfoFromJson(json);
}

@freezed
class ImageLinks with _$ImageLinks {
  const factory ImageLinks({
    String? smallThumbnail,
    String? thumbnail,
  }) = _ImageLinks;

  factory ImageLinks.fromJson(Map<String, dynamic> json) =>
      _$ImageLinksFromJson(json);
}