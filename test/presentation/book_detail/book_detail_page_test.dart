import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cubit_basic/presentation/book_detail/book_detail_page.dart';
import 'package:cubit_basic/domain/usecases/get_book_detail_usecase.dart';
import 'package:cubit_basic/domain/entities/book.dart';
import 'package:cubit_basic/domain/failures.dart';
import 'package:cubit_basic/di/locator.dart';
import 'package:dartz/dartz.dart';

// Mocks
class MockGetBookDetailUseCase extends Mock implements GetBookDetailUseCase {}

void main() {
  late MockGetBookDetailUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetBookDetailUseCase();
    if (sl.isRegistered<GetBookDetailUseCase>()) {
      sl.unregister<GetBookDetailUseCase>();
    }
    sl.registerFactory<GetBookDetailUseCase>(() => mockUseCase);
  });

  tearDown(() {
    if (sl.isRegistered<GetBookDetailUseCase>()) {
      sl.unregister<GetBookDetailUseCase>();
    }
  });

  Widget createWidgetUnderTest() {
    return const MaterialApp(
      home: BookDetailPage(id: '123'),
    );
  }

  group('BookDetailPage Widget Tests', () {
    testWidgets('should display book details when loaded',
            (WidgetTester tester) async {
          // arrange
          const book = Book(
            id: '123',
            title: 'Test Book',
            authors: ['Author 1', 'Author 2'],
            description: 'This is a test book description',
            publisher: 'Test Publisher',
            publishedDate: '2024-01-01',
          );

          when(() => mockUseCase('123')).thenAnswer(
                (_) async => const Right(book),
          );

          // act
          await tester.pumpWidget(createWidgetUnderTest());
          await tester.pumpAndSettle();

          // assert
          expect(find.text('Test Book'), findsOneWidget);
          expect(find.text('Author 1, Author 2'), findsOneWidget);
          expect(find.text('This is a test book description'), findsOneWidget);
          expect(find.text('책 소개'), findsOneWidget);
        });

    testWidgets('should display error message when error occurs',
            (WidgetTester tester) async {
          // arrange
          when(() => mockUseCase('123')).thenAnswer(
                (_) async => const Left(
              ApiFailure.serverError(
                code: 404,
                message: '책을 찾을 수 없습니다.',
              ),
            ),
          );

          // act
          await tester.pumpWidget(createWidgetUnderTest());
          await tester.pumpAndSettle();

          // assert
          expect(find.text('책 정보를 불러올 수 없습니다'), findsOneWidget);
          expect(find.text('책을 찾을 수 없습니다.'), findsOneWidget);
          expect(find.text('Error Code: 404'), findsOneWidget);
          expect(find.text('다시 시도'), findsOneWidget);
          expect(find.text('뒤로 가기'), findsOneWidget);
        });

    testWidgets('should call usecase again when retry button is tapped',
            (WidgetTester tester) async {
          // arrange
          when(() => mockUseCase('123')).thenAnswer(
                (_) async => const Left(
              ApiFailure.serverError(code: 500, message: '서버 오류'),
            ),
          );

          // act
          await tester.pumpWidget(createWidgetUnderTest());
          await tester.pumpAndSettle();

          // 다시 시도 버튼 탭
          await tester.tap(find.text('다시 시도'));
          await tester.pumpAndSettle();

          // assert - useCase가 2번 호출되었는지 확인 (초기 로드 + 재시도)
          verify(() => mockUseCase('123')).called(2);
        });

    testWidgets('should display network error icon for network errors',
            (WidgetTester tester) async {
          // arrange
          when(() => mockUseCase('123')).thenAnswer(
                (_) async => const Left(
              ApiFailure.networkError(message: '네트워크 오류'),
            ),
          );

          // act
          await tester.pumpWidget(createWidgetUnderTest());
          await tester.pumpAndSettle();

          // assert
          expect(find.byIcon(Icons.wifi_off), findsOneWidget);
          expect(find.text('네트워크 오류'), findsOneWidget);
        });
  });
}