import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/entities/book.dart';
import '../../domain/failures.dart';
import '../../domain/repositories/book_repository.dart';
import '../../data/network/api_service.dart';
import '../../data/mappers/book_mapper.dart';

class BookRepositoryImpl implements BookRepository {
  final ApiService _apiService;

  BookRepositoryImpl(this._apiService);

  @override
  Future<Either<ApiFailure, List<Book>>> getBooks({
    required String query,
    int maxResults = 20,
    int startIndex = 0,
  }) async {
    try {
      final response = await _apiService.getBooks(
        query,
        maxResults,
        startIndex,
      );

      // DTO를 Entity로 변환
      final books = BookMapper.toEntityList(response.items);

      return Right(books);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(
        ApiFailure.unexpected(message: '예상치 못한 오류가 발생했습니다: $e'),
      );
    }
  }

  @override
  Future<Either<ApiFailure, Book>> getBookById(String id) async {
    try {
      final dto = await _apiService.getBookById(id);
      final book = BookMapper.toEntity(dto);

      return Right(book);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(
        ApiFailure.unexpected(message: '예상치 못한 오류가 발생했습니다: $e'),
      );
    }
  }

  ApiFailure _handleDioError(DioException error) {
    if (error.response?.data is Map<String, dynamic>) {
      final data = error.response!.data as Map<String, dynamic>;
      final code = data['code'] as int? ?? 500;
      final message = data['message'] as String? ?? '오류가 발생했습니다.';

      return ApiFailure.serverError(code: code, message: message);
    }

    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout) {
      return ApiFailure.networkError(
        message: '네트워크 연결을 확인해주세요.',
      );
    }

    return ApiFailure.unexpected(
      message: error.message ?? '알 수 없는 오류가 발생했습니다.',
    );
  }
}