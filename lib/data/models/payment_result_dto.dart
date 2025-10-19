import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_result_dto.freezed.dart';
part 'payment_result_dto.g.dart';

/// 결제 결과 DTO (Data Transfer Object)
///
/// 네이티브 플랫폼(Android/iOS)으로부터 받은 결제 결과를 표현합니다.
/// JSON 직렬화/역직렬화를 지원하여 타입 안정성을 제공합니다.
@freezed
class PaymentResultDto with _$PaymentResultDto {
  /// PaymentResultDto 생성자
  ///
  /// [status] 결제 상태 (SUCCESS, FAILED, CANCELLED, ERROR)
  /// [message] 결과 메시지
  /// [transactionId] 거래 고유 ID (성공 시)
  /// [approvalNumber] 승인 번호 (성공 시)
  /// [timestamp] 결제 완료 시간 (밀리초, 성공 시)
  /// [amount] 결제 금액 (성공 시)
  /// [orderId] 주문 ID (성공 시)
  /// [errorCode] 에러 코드 (실패/에러 시)
  const factory PaymentResultDto({
    /// 결제 상태
    /// - SUCCESS: 결제 성공
    /// - CANCELLED: 사용자가 취소
    /// - FAILED: 결제 실패 (승인 거부 등)
    /// - ERROR: 시스템 에러 (앱 미설치, 타임아웃 등)
    required String status,

    /// 결과 메시지
    /// 사용자에게 표시할 메시지 또는 에러 설명
    required String message,

    /// 거래 고유 식별자 (성공 시에만 존재)
    String? transactionId,

    /// 승인 번호 (성공 시에만 존재)
    String? approvalNumber,

    /// 결제 완료 시간 (밀리초 단위 타임스탬프, 성공 시에만 존재)
    int? timestamp,

    /// 결제 금액 (성공 시에만 존재)
    String? amount,

    /// 주문 ID (성공 시에만 존재)
    String? orderId,

    /// 에러 코드 (에러 시에만 존재)
    /// - APP_NOT_INSTALLED: 결제 앱 미설치
    /// - LAUNCH_FAILED: 앱 실행 실패
    /// - TIMEOUT: 시간 초과
    /// - NO_ACTIVITY: Activity 없음
    /// - INVALID_PARAMS: 잘못된 파라미터
    /// - INVALID_RESPONSE: 잘못된 응답
    String? errorCode,
  }) = _PaymentResultDto;

  /// JSON에서 PaymentResultDto 생성
  ///
  /// 네이티브 플랫폼에서 반환한 Map<String, dynamic>을
  /// 타입 안전한 DTO 객체로 변환합니다.
  factory PaymentResultDto.fromJson(Map<String, dynamic> json) =>
      _$PaymentResultDtoFromJson(json);

  /// 결제 성공 여부를 반환합니다
  ///
  /// Returns: status가 SUCCESS인 경우 true
  const PaymentResultDto._();

  bool get isSuccess => status == 'SUCCESS';

  /// 결제 취소 여부를 반환합니다
  ///
  /// Returns: status가 CANCELLED인 경우 true
  bool get isCancelled => status == 'CANCELLED';

  /// 결제 실패 여부를 반환합니다
  ///
  /// Returns: status가 FAILED인 경우 true
  bool get isFailed => status == 'FAILED';

  /// 에러 발생 여부를 반환합니다
  ///
  /// Returns: status가 ERROR인 경우 true
  bool get isError => status == 'ERROR';
}

/// 결제 요청 DTO
///
/// 네이티브 플랫폼으로 전송할 결제 요청 데이터를 표현합니다.
@freezed
class PaymentRequestDto with _$PaymentRequestDto {
  /// PaymentRequestDto 생성자
  ///
  /// [amount] 결제 금액
  /// [orderId] 주문 고유 ID
  /// [productName] 상품명
  /// [testMode] 테스트 모드 여부
  /// [cardNumber] 카드번호 (암호화 전 평문)
  const factory PaymentRequestDto({
    /// 결제 금액 (문자열 형태)
    required String amount,

    /// 주문 고유 식별자
    required String orderId,

    /// 상품명
    required String productName,

    /// 테스트 모드 활성화 여부
    /// true: Mock 결제, false: 실제 결제
    required bool testMode,

    /// 카드번호 (숫자만, 공백 제거됨)
    /// 네이티브에서 AES-GCM으로 암호화되어 전송됩니다
    required String cardNumber,
  }) = _PaymentRequestDto;

  /// JSON으로 변환
  ///
  /// MethodChannel을 통해 네이티브로 전송할 때 사용됩니다.
  factory PaymentRequestDto.fromJson(Map<String, dynamic> json) =>
      _$PaymentRequestDtoFromJson(json);
}