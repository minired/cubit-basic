import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:cubit_basic/presentation/book_detail/cubit/book_detail_cubit.dart';
import 'package:cubit_basic/presentation/book_detail/cubit/book_detail_state.dart';
import 'package:cubit_basic/domain/usecases/get_book_detail_usecase.dart';
import 'package:cubit_basic/domain/entities/book.dart';
import 'package:cubit_basic/domain/failures.dart';

// Mock 클래스
class MockGetBookDetailUseCase extends Mock implements GetBookDetailUseCase {}

void main() {
  late BookDetailCubit cubit;
  late MockGetBookDetailUseCase mockGetBookDetailUseCase;

  setUp(() {
    mockGetBookDetailUseCase = MockGetBookDetailUseCase();
    cubit = BookDetailCubit(mockGetBookDetailUseCase);
  });

  tearDown(() {
    cubit.close();
  });

  group('BookDetailCubit', () {
    const tBookId = '123';
    const tBook = Book(
      id: tBookId,
      title: 'Test Book',
      authors: ['Test Author'],
      description: 'Test Description',
      thumbnailUrl: 'https://example.com/image.jpg',
      publisher: 'Test Publisher',
      publishedDate: '2024-01-01',
    );

    test('initial state should be BookDetailState.initial()', () {
      // assert
      expect(cubit.state, const BookDetailState.initial());
    });

    blocTest<BookDetailCubit, BookDetailState>(
      'emits [loading, loaded] when loadBookDetail is called with valid id',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId))
            .thenAnswer((_) async => const Right(tBook));
        return cubit;
      },
      act: (cubit) => cubit.loadBookDetail(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.loaded(tBook),
      ],
      verify: (_) {
        verify(() => mockGetBookDetailUseCase(tBookId)).called(1);
      },
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'emits [loading, error] when usecase returns ServerError',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId)).thenAnswer(
              (_) async => const Left(
            ApiFailure.serverError(
              code: 404,
              message: '요청한 리소스를 찾을 수 없습니다.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadBookDetail(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.error(
          code: 404,
          message: '요청한 리소스를 찾을 수 없습니다.',
        ),
      ],
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'emits [loading, error] when usecase returns NetworkError',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId)).thenAnswer(
              (_) async => const Left(
            ApiFailure.networkError(
              message: '네트워크 연결을 확인해주세요.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadBookDetail(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.error(
          code: 0,
          message: '네트워크 연결을 확인해주세요.',
        ),
      ],
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'emits [loading, error] when usecase returns UnexpectedError',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId)).thenAnswer(
              (_) async => const Left(
            ApiFailure.unexpected(
              message: '예상치 못한 오류가 발생했습니다.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadBookDetail(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.error(
          code: -1,
          message: '예상치 못한 오류가 발생했습니다.',
        ),
      ],
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'emits [loading, error] with 500 code when server error occurs',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId)).thenAnswer(
              (_) async => const Left(
            ApiFailure.serverError(
              code: 500,
              message: '서버 오류가 발생했습니다.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadBookDetail(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.error(
          code: 500,
          message: '서버 오류가 발생했습니다.',
        ),
      ],
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'retry should call loadBookDetail again',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId))
            .thenAnswer((_) async => const Right(tBook));
        return cubit;
      },
      act: (cubit) => cubit.retry(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.loaded(tBook),
      ],
      verify: (_) {
        verify(() => mockGetBookDetailUseCase(tBookId)).called(1);
      },
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'retry after error should reload book detail',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId))
            .thenAnswer((_) async => const Right(tBook));
        return cubit;
      },
      seed: () => const BookDetailState.error(
        code: 500,
        message: '서버 오류가 발생했습니다.',
      ),
      act: (cubit) => cubit.retry(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.loaded(tBook),
      ],
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'multiple loadBookDetail calls should work correctly',
      build: () {
        when(() => mockGetBookDetailUseCase(tBookId))
            .thenAnswer((_) async => const Right(tBook));
        when(() => mockGetBookDetailUseCase('456')).thenAnswer(
              (_) async => const Left(
            ApiFailure.serverError(
              code: 404,
              message: '요청한 리소스를 찾을 수 없습니다.',
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) async {
        cubit.loadBookDetail(tBookId);
        await Future.delayed(Duration.zero);
        cubit.loadBookDetail('456');
      },
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.loaded(tBook),
        const BookDetailState.loading(),
        const BookDetailState.error(
          code: 404,
          message: '요청한 리소스를 찾을 수 없습니다.',
        ),
      ],
    );

    blocTest<BookDetailCubit, BookDetailState>(
      'should handle book with minimal data',
      build: () {
        const minimalBook = Book(
          id: tBookId,
          title: 'Minimal Book',
          authors: [],
          description: 'No description available',
        );
        when(() => mockGetBookDetailUseCase(tBookId))
            .thenAnswer((_) async => const Right(minimalBook));
        return cubit;
      },
      act: (cubit) => cubit.loadBookDetail(tBookId),
      expect: () => [
        const BookDetailState.loading(),
        const BookDetailState.loaded(
          Book(
            id: tBookId,
            title: 'Minimal Book',
            authors: [],
            description: 'No description available',
          ),
        ),
      ],
    );
  });
}