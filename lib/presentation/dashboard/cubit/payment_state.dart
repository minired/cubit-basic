import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_state.freezed.dart';

/// 결제 화면의 UI 상태를 관리하는 State 클래스
///
/// Freezed를 사용하여 불변(immutable) 상태 객체를 생성합니다.
/// copyWith 메서드를 자동으로 생성하여 상태 업데이트를 간편하게 합니다.
///
/// 역할:
/// - UI에 표시할 정보 관리
/// - 사용자 상호작용 상태 추적
/// - 화면 렌더링을 위한 데이터 제공
@freezed
class PaymentState with _$PaymentState {
  /// PaymentState의 생성자
  ///
  /// [resultMessage] 결제 결과 또는 진행 상태 메시지
  /// [isLoading] 결제 처리 중 여부 (로딩 인디케이터 표시용)
  /// [isTestMode] 테스트 모드 활성화 여부 (실제 결제 vs 시뮬레이션)
  const factory PaymentState({
    /// 사용자에게 표시할 결과 메시지
    ///
    /// 예시:
    /// - 초기 상태: "결제 대기 중"
    /// - 진행 중: "결제 앱 실행 중..."
    /// - 성공: "결제 성공\n승인번호: APPR_1234"
    /// - 실패: "결제 실패\n카드 승인이 거부되었습니다"
    /// - 취소: "결제 취소\n사용자가 결제를 취소했습니다"
    @Default('결제 대기 중') String resultMessage,

    /// 결제 진행 중 여부
    ///
    /// true일 때:
    /// - 로딩 스피너 표시
    /// - 결제하기 버튼 비활성화
    /// - 폼 입력 필드 비활성화 (선택적)
    ///
    /// false일 때:
    /// - 일반 UI 상태
    /// - 사용자 입력 가능
    @Default(false) bool isLoading,

    /// 테스트 모드 활성화 여부
    ///
    /// true (테스트 모드):
    /// - 실제 결제 앱을 호출하지 않음
    /// - 2초 후 자동으로 성공 응답 반환
    /// - 네이티브 암호화 로직 실행
    /// - 개발 및 테스트 환경에서 사용
    ///
    /// false (실제 결제 모드):
    /// - 실제 결제 앱 호출
    /// - 실제 결제 프로세스 진행
    /// - 실제 카드 승인 처리
    /// - 프로덕션 환경에서 사용
    @Default(false) bool isTestMode,
  }) = _PaymentState;
}