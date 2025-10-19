import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_result.freezed.dart';

/// 결제 결과 엔티티 (Domain Entity)
@freezed
class PaymentResult with _$PaymentResult {
  const PaymentResult._();

  /// PaymentResult 생성자
  ///
  /// [status] 결제 상태 (SUCCESS, FAILED, CANCELLED, ERROR)
  /// [message] 결과 메시지
  /// [transactionId] 거래 고유 ID (선택적)
  /// [approvalNumber] 승인 번호 (선택적)
  /// [timestamp] 결제 완료 시간 (선택적)
  /// [amount] 결제 금액 (선택적)
  /// [orderId] 주문 ID (선택적)
  /// [errorCode] 에러 코드 (선택적)
  const factory PaymentResult({
    /// 결제 상태
    required String status,

    /// 결과 메시지
    required String message,

    /// 거래 고유 식별자
    String? transactionId,

    /// 승인 번호
    String? approvalNumber,

    /// 결제 완료 시간 (DateTime으로 변환됨)
    DateTime? timestamp,

    /// 결제 금액
    String? amount,

    /// 주문 ID
    String? orderId,

    /// 에러 코드
    String? errorCode,
  }) = _PaymentResult;

  /// 결제 성공 여부
  ///
  /// Returns: status가 SUCCESS인 경우 true
  bool get isSuccess => status == 'SUCCESS';

  /// 결제 취소 여부
  ///
  /// Returns: status가 CANCELLED인 경우 true
  bool get isCancelled => status == 'CANCELLED';

  /// 결제 실패 여부
  ///
  /// Returns: status가 FAILED인 경우 true
  bool get isFailed => status == 'FAILED';

  /// 에러 발생 여부
  ///
  /// Returns: status가 ERROR인 경우 true
  bool get isError => status == 'ERROR';

  /// 사용자 친화적인 상태 메시지를 반환합니다
  ///
  /// Returns: 한글로 된 상태 메시지
  String get statusMessage {
    if (isSuccess) return '결제 성공';
    if (isCancelled) return '결제 취소';
    if (isFailed) return '결제 실패';
    if (isError) return '오류 발생';
    return '알 수 없음';
  }

  /// 결제 완료 여부 (성공 또는 취소)
  ///
  /// Returns: 결제가 완료된 경우 true (성공 또는 취소)
  bool get isCompleted => isSuccess || isCancelled;

  /// 재시도 가능 여부
  ///
  /// Returns: 에러 또는 실패인 경우 true (재시도 가능)
  bool get canRetry => isError || isFailed;
}