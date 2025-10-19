import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/book.dart';

part 'books_state.freezed.dart';

@freezed
class BooksState with _$BooksState {
  const factory BooksState.initial() = _Initial;
  const factory BooksState.loading() = _Loading;
  const factory BooksState.loaded(List<Book> books) = _Loaded;
  const factory BooksState.error({
    required int code,
    required String message,
  }) = _Error;
}