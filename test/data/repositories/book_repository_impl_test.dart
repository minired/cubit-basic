import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:cubit_basic/domain/repositories/book_repository_impl.dart';
import 'package:cubit_basic/data/network/api_service.dart';
import 'package:cubit_basic/data/models/book_dto.dart';
import 'package:cubit_basic/domain/entities/book.dart';
import 'package:cubit_basic/domain/failures.dart';
class MockApiService extends Mock implements ApiService {}

void main() {
  late BookRepositoryImpl repository;
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
    repository = BookRepositoryImpl(mockApiService);
  });

  group('getBooks', () {
    const tQuery = 'flutter';
    const tMaxResults = 20;
    const tStartIndex = 0;

    // VolumeInfo 객체로 생성
    final tBooksResponse = BooksResponse(
      totalItems: 2,
      items: [
        BookDto(
          id: '1',
          volumeInfo: VolumeInfo(
            title: 'Flutter Book 1',
            authors: ['Author 1'],
            description: 'Description 1',
          ),
        ),
        BookDto(
          id: '2',
          volumeInfo: VolumeInfo(
            title: 'Flutter Book 2',
            authors: ['Author 2'],
            description: 'Description 2',
          ),
        ),
      ],
    );

    test('should return list of books when API call is successful', () async {
      // arrange
      when(() => mockApiService.getBooks(tQuery, tMaxResults, tStartIndex))
          .thenAnswer((_) async => tBooksResponse);

      // act
      final result = await repository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result.isRight(), true);
      result.fold(
            (failure) => fail('Should return Right'),
            (books) {
          expect(books, isA<List<Book>>());
          expect(books.length, 2);
          expect(books[0].id, '1');
          expect(books[0].title, 'Flutter Book 1');
          expect(books[1].id, '2');
          expect(books[1].title, 'Flutter Book 2');
        },
      );

      verify(() => mockApiService.getBooks(tQuery, tMaxResults, tStartIndex))
          .called(1);
    });

    test('should return ServerError when API returns 500', () async {
      // arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/volumes'),
        response: Response(
          requestOptions: RequestOptions(path: '/volumes'),
          statusCode: 500,
          data: {
            'code': 500,
            'message': '서버 오류가 발생했습니다.',
          },
        ),
        type: DioExceptionType.badResponse,
      );

      when(() => mockApiService.getBooks(tQuery, tMaxResults, tStartIndex))
          .thenThrow(dioError);

      // act
      final result = await repository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result.isLeft(), true);
      result.fold(
            (failure) {
          expect(failure, isA<ServerError>());
          failure.when(
            serverError: (code, message) {
              expect(code, 500);
              expect(message, '서버 오류가 발생했습니다.');
            },
            networkError: (_) => fail('Should be ServerError'),
            unexpected: (_) => fail('Should be ServerError'),
          );
        },
            (books) => fail('Should return Left'),
      );
    });

    test('should return NetworkError when connection fails', () async {
      // arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/volumes'),
        type: DioExceptionType.connectionError,
        message: 'No internet connection',
      );

      when(() => mockApiService.getBooks(tQuery, tMaxResults, tStartIndex))
          .thenThrow(dioError);

      // act
      final result = await repository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result.isLeft(), true);
      result.fold(
            (failure) {
          expect(failure, isA<NetworkError>());
          failure.when(
            serverError: (_, __) => fail('Should be NetworkError'),
            networkError: (message) {
              expect(message, '네트워크 연결을 확인해주세요.');
            },
            unexpected: (_) => fail('Should be NetworkError'),
          );
        },
            (books) => fail('Should return Left'),
      );
    });

    test('should return UnexpectedError when unknown error occurs', () async {
      // arrange
      when(() => mockApiService.getBooks(tQuery, tMaxResults, tStartIndex))
          .thenThrow(Exception('Unknown error'));

      // act
      final result = await repository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result.isLeft(), true);
      result.fold(
            (failure) {
          expect(failure, isA<UnexpectedError>());
        },
            (books) => fail('Should return Left'),
      );
    });
  });

  group('getBookById', () {
    const tBookId = '123';

    final tBookDto = BookDto(
      id: tBookId,
      volumeInfo: VolumeInfo(
        title: 'Test Book',
        authors: ['Test Author'],
        description: 'Test Description',
      ),
    );

    test('should return book when API call is successful', () async {
      // arrange
      when(() => mockApiService.getBookById(tBookId))
          .thenAnswer((_) async => tBookDto);

      // act
      final result = await repository.getBookById(tBookId);

      // assert
      expect(result.isRight(), true);
      result.fold(
            (failure) => fail('Should return Right'),
            (book) {
          expect(book, isA<Book>());
          expect(book.id, tBookId);
          expect(book.title, 'Test Book');
        },
      );

      verify(() => mockApiService.getBookById(tBookId)).called(1);
    });

    test('should return ServerError when book not found (404)', () async {
      // arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/volumes/$tBookId'),
        response: Response(
          requestOptions: RequestOptions(path: '/volumes/$tBookId'),
          statusCode: 404,
          data: {
            'code': 404,
            'message': '요청한 리소스를 찾을 수 없습니다.',
          },
        ),
        type: DioExceptionType.badResponse,
      );

      when(() => mockApiService.getBookById(tBookId)).thenThrow(dioError);

      // act
      final result = await repository.getBookById(tBookId);

      // assert
      expect(result.isLeft(), true);
      result.fold(
            (failure) {
          expect(failure, isA<ServerError>());
          failure.when(
            serverError: (code, message) {
              expect(code, 404);
            },
            networkError: (_) => fail('Should be ServerError'),
            unexpected: (_) => fail('Should be ServerError'),
          );
        },
            (book) => fail('Should return Left'),
      );
    });
  });
}