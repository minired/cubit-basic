import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cubit_basic/presentation/books/books_page.dart';
import 'package:cubit_basic/domain/usecases/get_books_usecase.dart';
import 'package:cubit_basic/domain/entities/book.dart';
import 'package:cubit_basic/domain/failures.dart';
import 'package:cubit_basic/di/locator.dart';
import 'package:dartz/dartz.dart';

// Mock
class MockGetBooksUseCase extends Mock implements GetBooksUseCase {}

void main() {
  late MockGetBooksUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetBooksUseCase();
    if (sl.isRegistered<GetBooksUseCase>()) {
      sl.unregister<GetBooksUseCase>();
    }
    sl.registerFactory<GetBooksUseCase>(() => mockUseCase);
  });

  tearDown(() {
    if (sl.isRegistered<GetBooksUseCase>()) {
      sl.unregister<GetBooksUseCase>();
    }
  });

  Widget createWidgetUnderTest() {
    return const MaterialApp(
      home: BooksPage(),
    );
  }

  group('BooksPage Widget Tests', () {
    testWidgets('should display initial state with search hint',
            (WidgetTester tester) async {
          // act
          await tester.pumpWidget(createWidgetUnderTest());

          // assert
          expect(find.text('Books Search'), findsOneWidget);
          expect(find.text('책을 검색해보세요!'), findsOneWidget);
          expect(find.byIcon(Icons.book_outlined), findsOneWidget);
        });

    testWidgets('should display books list when search returns results',
            (WidgetTester tester) async {
          // arrange
          final books = [
            const Book(
              id: '1',
              title: 'Flutter Book',
              authors: ['Author 1'],
              description: 'Description',
            ),
          ];

          when(() => mockUseCase(query: 'flutter', maxResults: 20, startIndex: 0))
              .thenAnswer((_) async => Right(books));

          // act
          await tester.pumpWidget(createWidgetUnderTest());
          await tester.enterText(find.byType(SearchBar), 'flutter');
          await tester.testTextInput.receiveAction(TextInputAction.done);
          await tester.pumpAndSettle();

          // assert
          expect(find.text('Flutter Book'), findsOneWidget);
          expect(find.text('Author 1'), findsOneWidget);
        });

    testWidgets('should display error when search fails',
            (WidgetTester tester) async {
          // arrange
          when(() => mockUseCase(query: 'flutter', maxResults: 20, startIndex: 0))
              .thenAnswer(
                (_) async => const Left(
              ApiFailure.networkError(message: '네트워크 오류'),
            ),
          );

          // act
          await tester.pumpWidget(createWidgetUnderTest());
          await tester.enterText(find.byType(SearchBar), 'flutter');
          await tester.testTextInput.receiveAction(TextInputAction.done);
          await tester.pumpAndSettle();

          // assert
          expect(find.text('오류가 발생했습니다'), findsOneWidget);
          expect(find.text('네트워크 오류'), findsOneWidget);
        });

    testWidgets('should display empty state when no results',
            (WidgetTester tester) async {
          // arrange
          when(() => mockUseCase(query: 'xyz', maxResults: 20, startIndex: 0))
              .thenAnswer((_) async => const Right([]));

          // act
          await tester.pumpWidget(createWidgetUnderTest());
          await tester.enterText(find.byType(SearchBar), 'xyz');
          await tester.testTextInput.receiveAction(TextInputAction.done);
          await tester.pumpAndSettle();

          // assert
          expect(find.text('검색 결과가 없습니다'), findsOneWidget);
          expect(find.text('다른 키워드로 검색해보세요'), findsOneWidget);
        });
  });
}