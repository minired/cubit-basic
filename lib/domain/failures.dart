import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
class ApiFailure with _$ApiFailure {
  const factory ApiFailure.serverError({
    required int code,
    required String message,
  }) = ServerError;

  const factory ApiFailure.networkError({
    required String message,
  }) = NetworkError;

  const factory ApiFailure.unexpected({
    required String message,
  }) = UnexpectedError;
}