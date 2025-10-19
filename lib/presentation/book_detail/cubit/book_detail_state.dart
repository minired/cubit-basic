import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/book.dart';

part 'book_detail_state.freezed.dart';

@freezed
class BookDetailState with _$BookDetailState {
  const factory BookDetailState.initial() = _Initial;
  const factory BookDetailState.loading() = _Loading;
  const factory BookDetailState.loaded(Book book) = _Loaded;
  const factory BookDetailState.error({
    required int code,
    required String message,
  }) = _Error;
}