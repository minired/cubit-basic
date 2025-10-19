import 'package:dartz/dartz.dart';
import '../entities/book.dart';
import '../failures.dart';
import '../repositories/book_repository.dart';

class GetBooksUseCase {
  final BookRepository _repository;

  GetBooksUseCase(this._repository);

  Future<Either<ApiFailure, List<Book>>> call({
    required String query,
    int maxResults = 20,
    int startIndex = 0,
  }) async {
    // 비즈니스 로직 검증
    if (query.trim().isEmpty) {
      return Left(
        ApiFailure.unexpected(message: '검색어를 입력해주세요.'),
      );
    }

    if (query.length < 2) {
      return Left(
        ApiFailure.unexpected(message: '검색어는 최소 2자 이상이어야 합니다.'),
      );
    }

    return await _repository.getBooks(
      query: query.trim(),
      maxResults: maxResults,
      startIndex: startIndex,
    );
  }
}