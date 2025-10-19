import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:cubit_basic/presentation/books/cubit/books_cubit.dart';
import 'package:cubit_basic/presentation/books/cubit/books_state.dart';
import 'package:cubit_basic/domain/usecases/get_books_usecase.dart';
import 'package:cubit_basic/domain/entities/book.dart';
import 'package:cubit_basic/domain/failures.dart';

// Mock 클래스
class MockGetBooksUseCase extends Mock implements GetBooksUseCase {}

void main() {
  late BooksCubit cubit;
  late MockGetBooksUseCase mockGetBooksUseCase;

  setUp(() {
    mockGetBooksUseCase = MockGetBooksUseCase();
    cubit = BooksCubit(mockGetBooksUseCase);
  });

  tearDown(() {
    cubit.close();
  });

  group('BooksCubit', () {
    const tQuery = 'flutter';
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

    test('initial state should be BooksState.initial()', () {
      // assert
      expect(cubit.state, const BooksState.initial());
    });

    blocTest<BooksCubit, BooksState>(
      'emits [loading, loaded] when searchBooks is called with valid query',
      build: () {
        when(() => mockGetBooksUseCase(
          query: tQuery,
          maxResults: 20,
        )).thenAnswer((_) async => Right(tBooks));
        return cubit;
      },
      act: (cubit) => cubit.searchBooks(tQuery),
      expect: () => [
        const BooksState.loading(),
        BooksState.loaded(tBooks),
      ],
      verify: (_) {
        verify(() => mockGetBooksUseCase(
          query: tQuery,
          maxResults: 20,
        )).called(1);
      },
    );

    blocTest<BooksCubit, BooksState>(
      'emits [initial] when searchBooks is called with empty query',
      build: () => cubit,
      act: (cubit) => cubit.searchBooks(''),
      expect: () => [
        const BooksState.initial(),
      ],
      verify: (_) {
        verifyZeroInteractions(mockGetBooksUseCase);
      },
    );

    blocTest<BooksCubit, BooksState>(
      'emits [initial] when searchBooks is called with whitespace query',
      build: () => cubit,
      act: (cubit) => cubit.searchBooks('   '),
      expect: () => [
        const BooksState.initial(),
      ],
      verify: (_) {
        verifyZeroInteractions(mockGetBooksUseCase);
      },
    );

    blocTest<BooksCubit, BooksState>(
      'emits [loading, error] when usecase returns ServerError',
      build: () {
        when(() => mockGetBooksUseCase(
          query: tQuery,
          maxResults: 20,
        )).thenAnswer(
              (_) async => const Left(
            ApiFailure.serverError(
              code: 500,
              message: '서버 오류가 발생했습니다.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.searchBooks(tQuery),
      expect: () => [
        const BooksState.loading(),
        const BooksState.error(
          code: 500,
          message: '서버 오류가 발생했습니다.',
        ),
      ],
    );

    blocTest<BooksCubit, BooksState>(
      'emits [loading, error] when usecase returns NetworkError',
      build: () {
        when(() => mockGetBooksUseCase(
          query: tQuery,
          maxResults: 20,
        )).thenAnswer(
              (_) async => const Left(
            ApiFailure.networkError(
              message: '네트워크 연결을 확인해주세요.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.searchBooks(tQuery),
      expect: () => [
        const BooksState.loading(),
        const BooksState.error(
          code: 0,
          message: '네트워크 연결을 확인해주세요.',
        ),
      ],
    );

    blocTest<BooksCubit, BooksState>(
      'emits [loading, error] when usecase returns UnexpectedError',
      build: () {
        when(() => mockGetBooksUseCase(
          query: tQuery,
          maxResults: 20,
        )).thenAnswer(
              (_) async => const Left(
            ApiFailure.unexpected(
              message: '예상치 못한 오류가 발생했습니다.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.searchBooks(tQuery),
      expect: () => [
        const BooksState.loading(),
        const BooksState.error(
          code: -1,
          message: '예상치 못한 오류가 발생했습니다.',
        ),
      ],
    );

    blocTest<BooksCubit, BooksState>(
      'emits [loaded] with empty list when no books found',
      build: () {
        when(() => mockGetBooksUseCase(
          query: tQuery,
          maxResults: 20,
        )).thenAnswer((_) async => const Right([]));
        return cubit;
      },
      act: (cubit) => cubit.searchBooks(tQuery),
      expect: () => [
        const BooksState.loading(),
        const BooksState.loaded([]),
      ],
    );

    blocTest<BooksCubit, BooksState>(
      'emits [initial] when reset is called',
      build: () => cubit,
      seed: () => BooksState.loaded(tBooks),
      act: (cubit) => cubit.reset(),
      expect: () => [
        const BooksState.initial(),
      ],
    );

    blocTest<BooksCubit, BooksState>(
      'multiple searches should work correctly',
      build: () {
        when(() => mockGetBooksUseCase(
          query: 'flutter',
          maxResults: 20,
        )).thenAnswer((_) async => Right(tBooks));
        when(() => mockGetBooksUseCase(
          query: 'dart',
          maxResults: 20,
        )).thenAnswer((_) async => const Right([]));
        return cubit;
      },
      act: (cubit) async {
        cubit.searchBooks('flutter');
        await Future.delayed(Duration.zero);
        cubit.searchBooks('dart');
      },
      expect: () => [
        const BooksState.loading(),
        BooksState.loaded(tBooks),
        const BooksState.loading(),
        const BooksState.loaded([]),
      ],
    );
  });
}