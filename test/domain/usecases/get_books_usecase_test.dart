import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:cubit_basic/domain/usecases/get_books_usecase.dart';
import 'package:cubit_basic/domain/repositories/book_repository.dart';
import 'package:cubit_basic/domain/entities/book.dart';
import 'package:cubit_basic/domain/failures.dart';

// Mock 클래스
class MockBookRepository extends Mock implements BookRepository {}

void main() {
  late GetBooksUseCase useCase;
  late MockBookRepository mockRepository;

  setUp(() {
    mockRepository = MockBookRepository();
    useCase = GetBooksUseCase(mockRepository);
  });

  group('GetBooksUseCase', () {
    const tQuery = 'flutter';
    const tMaxResults = 20;
    const tStartIndex = 0;

    final tBooks = [
      const Book(
        id: '1',
        title: 'Flutter Book 1',
        authors: ['Author 1'],
        description: 'Description 1',
      ),
      const Book(
        id: '2',
        title: 'Flutter Book 2',
        authors: ['Author 2'],
        description: 'Description 2',
      ),
    ];

    test('should return list of books when query is valid', () async {
      // arrange
      when(() => mockRepository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      )).thenAnswer((_) async => Right(tBooks));

      // act
      final result = await useCase(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result, Right(tBooks));
      verify(() => mockRepository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      )).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when query is empty', () async {
      // act
      final result = await useCase(
        query: '',
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result.isLeft(), true);
      result.fold(
            (failure) {
          expect(failure, isA<UnexpectedError>());
          failure.when(
            serverError: (_, __) => fail('Should be UnexpectedError'),
            networkError: (_) => fail('Should be UnexpectedError'),
            unexpected: (message) {
              expect(message, '검색어를 입력해주세요.');
            },
          );
        },
            (books) => fail('Should return Left'),
      );

      verifyZeroInteractions(mockRepository);
    });

    test('should return failure when query is too short (< 2 characters)',
            () async {
          // act
          final result = await useCase(
            query: 'a',
            maxResults: tMaxResults,
            startIndex: tStartIndex,
          );

          // assert
          expect(result.isLeft(), true);
          result.fold(
                (failure) {
              expect(failure, isA<UnexpectedError>());
              failure.when(
                serverError: (_, __) => fail('Should be UnexpectedError'),
                networkError: (_) => fail('Should be UnexpectedError'),
                unexpected: (message) {
                  expect(message, '검색어는 최소 2자 이상이어야 합니다.');
                },
              );
            },
                (books) => fail('Should return Left'),
          );

          verifyZeroInteractions(mockRepository);
        });

    test('should trim query before validation', () async {
      // arrange
      const tQueryWithSpaces = '  flutter  ';
      when(() => mockRepository.getBooks(
        query: tQuery, // trimmed
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      )).thenAnswer((_) async => Right(tBooks));

      // act
      final result = await useCase(
        query: tQueryWithSpaces,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result, Right(tBooks));
      verify(() => mockRepository.getBooks(
        query: tQuery, // verify trimmed query
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      )).called(1);
    });

    test('should return failure from repository when API call fails', () async {
      // arrange
      const tFailure = ApiFailure.serverError(
        code: 500,
        message: '서버 오류가 발생했습니다.',
      );

      when(() => mockRepository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      )).thenAnswer((_) async => const Left(tFailure));

      // act
      final result = await useCase(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      );

      // assert
      expect(result, const Left(tFailure));
      verify(() => mockRepository.getBooks(
        query: tQuery,
        maxResults: tMaxResults,
        startIndex: tStartIndex,
      )).called(1);
    });
  });
}