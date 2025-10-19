// lib/presentation/scanner/cubit/scanner_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'scanner_state.dart';
import '../../../domain/navigate_if_valid_usecase.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final NavigateIfValidUseCase _useCase;

  ScannerCubit(this._useCase) : super(const ScannerState());

  /// 입력값 변경 시 에러를 초기화
  void setInput(String value) => emit(state.copyWith(input: value, error: null));

  /// 에러 설정 (+ 에러가 있으면 진행 상태 해제)
  void setError(String? error) =>
      emit(state.copyWith(error: error, isProcessing: false));

  /// 진행 상태 토글
  void setProcessing(bool processing) =>
      emit(state.copyWith(isProcessing: processing));

  /// 상태 전체 초기화 (별칭: clear / clearAll)
  void clear() => emit(const ScannerState());
  void clearAll() => emit(const ScannerState());

  /// 스캔 실행 (검증 → 유스케이스 호출 → 상태 전이)
  Future<void> scan() async {
    final input = state.input.trim();
    if (input.isEmpty) {
      emit(state.copyWith(error: '스캔 코드가 비어 있습니다.'));
      return;
    }

    emit(state.copyWith(isProcessing: true, error: null));
    await Future.delayed(const Duration(milliseconds: 500)); // 시뮬 지연

    final item = _useCase(input);
    if (item != null) {
      // 성공 → 네비게이션 대상(id)만 상태로 알림 (one-shot)
      emit(state.copyWith(isProcessing: false, navigateToId: item.id));
    } else {
      emit(state.copyWith(
        isProcessing: false,
        error: '유효하지 않은 ID입니다: "$input"',
      ));
    }
  }

  /// 네비게이션 신호(한 번 쓰고 지울 필드) 소거
  void ackNavigation() => emit(state.copyWith(navigateToId: null));
}
