import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:cubit_basic/domain/usecases/get_book_detail_usecase.dart';
import 'package:cubit_basic/domain/repositories/book_repository.dart';
import 'package:cubit_basic/domain/entities/book.dart';
import 'package:cubit_basic/domain/failures.dart';

// Mock 클래스
class MockBookRepository extends Mock implements BookRepository {}

void main() {
  late GetBookDetailUseCase useCase;
  late MockBookRepository mockRepository;

  setUp(() {
    mockRepository = MockBookRepository();
    useCase = GetBookDetailUseCase(mockRepository);
  });

  group('GetBookDetailUseCase', () {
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

    test('should return book when id is valid', () async {
      // arrange
      when(() => mockRepository.getBookById(tBookId))
          .thenAnswer((_) async => const Right(tBook));

      // act
      final result = await useCase(tBookId);

      // assert
      expect(result, const Right(tBook));
      verify(() => mockRepository.getBookById(tBookId)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when id is empty', () async {
      // act
      final result = await useCase('');

      // assert
      expect(result.isLeft(), true);
      result.fold(
            (failure) {
          expect(failure, isA<UnexpectedError>());
          failure.when(
            serverError: (_, __) => fail('Should be UnexpectedError'),
            networkError: (_) => fail('Should be UnexpectedError'),
            unexpected: (message) {
              expect(message, '책 ID가 필요합니다.');
            },
          );
        },
            (book) => fail('Should return Left'),
      );

      verifyZeroInteractions(mockRepository);
    });

    test('should trim id before validation', () async {
      // arrange
      const tIdWithSpaces = '  $tBookId  ';
      when(() => mockRepository.getBookById(tBookId))
          .thenAnswer((_) async => const Right(tBook));

      // act
      final result = await useCase(tIdWithSpaces);

      // assert
      expect(result, const Right(tBook));
      verify(() => mockRepository.getBookById(tBookId)).called(1);
    });

    test('should return failure from repository when book not found', () async {
      // arrange
      const tFailure = ApiFailure.serverError(
        code: 404,
        message: '요청한 리소스를 찾을 수 없습니다.',
      );

      when(() => mockRepository.getBookById(tBookId))
          .thenAnswer((_) async => const Left(tFailure));

      // act
      final result = await useCase(tBookId);

      // assert
      expect(result, const Left(tFailure));
      verify(() => mockRepository.getBookById(tBookId)).called(1);
    });

    test('should return NetworkError when connection fails', () async {
      // arrange
      const tFailure = ApiFailure.networkError(
        message: '네트워크 연결을 확인해주세요.',
      );

      when(() => mockRepository.getBookById(tBookId))
          .thenAnswer((_) async => const Left(tFailure));

      // act
      final result = await useCase(tBookId);

      // assert
      expect(result, const Left(tFailure));
      verify(() => mockRepository.getBookById(tBookId)).called(1);
    });
  });
}