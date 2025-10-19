// lib/presentation/scanner/cubit/scanner_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'scanner_state.freezed.dart';

@freezed
class ScannerState with _$ScannerState {
  const factory ScannerState({
    @Default('') String input,
    String? error,
    @Default(false) bool isProcessing,
    String? navigateToId,
  }) = _ScannerState;
}
