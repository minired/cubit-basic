import 'package:dartz/dartz.dart';
import '../entities/book.dart';
import '../failures.dart';
import '../repositories/book_repository.dart';

class GetBookDetailUseCase {
  final BookRepository _repository;

  GetBookDetailUseCase(this._repository);

  Future<Either<ApiFailure, Book>> call(String id) async {
    // 비즈니스 로직 검증
    if (id.trim().isEmpty) {
      return Left(
        ApiFailure.unexpected(message: '책 ID가 필요합니다.'),
      );
    }

    return await _repository.getBookById(id.trim());
  }
}