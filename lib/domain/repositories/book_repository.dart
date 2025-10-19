import 'package:dartz/dartz.dart';
import '../entities/book.dart';
import '../failures.dart';

abstract class BookRepository {
  Future<Either<ApiFailure, List<Book>>> getBooks({
    required String query,
    int maxResults = 20,
    int startIndex = 0,
  });

  Future<Either<ApiFailure, Book>> getBookById(String id);
}