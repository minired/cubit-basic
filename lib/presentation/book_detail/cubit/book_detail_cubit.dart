import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/failures.dart';
import '../../../domain/usecases/get_book_detail_usecase.dart';
import 'book_detail_state.dart';



class BookDetailCubit extends Cubit<BookDetailState> {
  final GetBookDetailUseCase _getBookDetailUseCase;

  BookDetailCubit(this._getBookDetailUseCase)
      : super(const BookDetailState.initial());

  Future<void> loadBookDetail(String id) async {
    emit(const BookDetailState.loading());

    final result = await _getBookDetailUseCase(id);

    result.fold(
          (failure) => _handleFailure(failure),
          (book) => emit(BookDetailState.loaded(book)),
    );
  }

  void _handleFailure(ApiFailure failure) {
    failure.when(
      serverError: (code, message) {
        emit(BookDetailState.error(code: code, message: message));
      },
      networkError: (message) {
        emit(BookDetailState.error(code: 0, message: message));
      },
      unexpected: (message) {
        emit(BookDetailState.error(code: -1, message: message));
      },
    );
  }

  void retry(String id) {
    loadBookDetail(id);
  }
}