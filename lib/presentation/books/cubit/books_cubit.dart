import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/failures.dart';
import '../../../domain/usecases/get_books_usecase.dart';
import 'books_state.dart';


class BooksCubit extends Cubit<BooksState> {
  final GetBooksUseCase _getBooksUseCase;

  BooksCubit(this._getBooksUseCase) : super(const BooksState.initial());

  Future<void> searchBooks(String query) async {
    if (query.trim().isEmpty) {
      emit(const BooksState.initial());
      return;
    }

    emit(const BooksState.loading());

    final result = await _getBooksUseCase(
      query: query,
      maxResults: 20,
    );

    result.fold(
          (failure) => _handleFailure(failure),
          (books) => emit(BooksState.loaded(books)),
    );
  }

  void _handleFailure(ApiFailure failure) {
    failure.when(
      serverError: (code, message) {
        emit(BooksState.error(code: code, message: message));
      },
      networkError: (message) {
        emit(BooksState.error(code: 0, message: message));
      },
      unexpected: (message) {
        emit(BooksState.error(code: -1, message: message));
      },
    );
  }

  void reset() {
    emit(const BooksState.initial());
  }
}