import '../models/book_dto.dart';
import '../../domain/entities/book.dart';

class BookMapper {
  static Book toEntity(BookDto dto) {
    return Book(
      id: dto.id,
      title: dto.volumeInfo.title  ?? 'No Title',
      authors: dto.volumeInfo.authors,
      description: dto.volumeInfo.description.isEmpty
          ? 'No description available'
          : dto.volumeInfo.description,
      thumbnailUrl: dto.volumeInfo.imageLinks?.thumbnail?.replaceFirst(
        'http://',
        'https://',
      ),
      publisher: dto.volumeInfo.publisher,
      publishedDate: dto.volumeInfo.publishedDate,
    );
  }

  static List<Book> toEntityList(List<BookDto> dtoList) {
    return dtoList.map((dto) => toEntity(dto)).toList();
  }
}