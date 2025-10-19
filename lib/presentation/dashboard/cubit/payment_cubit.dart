import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/datasources/payment_platform_datasource.dart';
import '../../../data/mappers/payment_mapper.dart';
import '../../../domain/entities/payment_result.dart';
import 'payment_state.dart';

/// 결제 비즈니스 로직을 관리하는 Cubit
///
/// PaymentPlatformDatasource를 통해 결제 처리를 수행하고,
/// Mapper를 사용하여 DTO를 Entity로 변환합니다.
/// UI와 비즈니스 로직을 분리하여 테스트 가능성을 높입니다.
class PaymentCubit extends Cubit<PaymentState> {
  /// 네이티브 플랫폼 데이터 소스
  final PaymentPlatformDatasource _datasource;

  /// PaymentCubit 생성자
  ///
  /// [_datasource] 의존성 주입을 통해 데이터 소스를 받습니다.
  /// 초기 상태는 PaymentState의 기본값(결제 대기 중)으로 설정됩니다.
  PaymentCubit(this._datasource) : super(const PaymentState());

  /// 테스트 모드를 토글합니다
  ///
  /// [value] true: 테스트 모드 활성화, false: 실제 결제 모드
  ///
  /// 테스트 모드에서는 실제 결제 앱을 호출하지 않고
  /// 2초 후 자동으로 성공 응답을 반환합니다.
  void toggleTestMode(bool value) {
    emit(state.copyWith(isTestMode: value));
  }

  /// 결제를 실행합니다
  ///
  /// [amount] 결제 금액 (문자열, 예: "10000")
  /// [cardNumber] 카드번호 (공백 제거된 숫자, 예: "1234567890123456")
  ///
  /// 결제 프로세스:
  /// 1. 로딩 상태로 변경
  /// 2. Mapper를 통해 PaymentRequestDto 생성
  /// 3. Datasource를 통해 결제 요청 (DTO 반환)
  /// 4. Mapper를 통해 DTO -> Entity 변환
  /// 5. Entity 기반으로 상태 업데이트
  Future<void> launchPayment({
    required String amount,
    required String cardNumber,
  }) async {
    // 1단계: 로딩 시작
    emit(state.copyWith(
      isLoading: true,
      resultMessage: '결제 앱 실행 중...',
    ));

    try {
      // 2단계: Mapper를 통해 요청 DTO 생성
      final request = PaymentMapper.createRequest(
        amount: amount,
        orderId: _generateOrderId(),
        productName: '테스트 상품',
        testMode: state.isTestMode,
        cardNumber: cardNumber,
      );

      // 3단계: 데이터 소스를 통해 결제 요청 (DTO 반환)
      final dto = await _datasource.processPayment(request);

      // 4단계: Mapper를 통해 DTO -> Entity 변환
      final PaymentResult entity = PaymentMapper.toEntity(dto);

      // 5단계: Entity 기반으로 상태 업데이트
      _handlePaymentResult(entity);
    } catch (e) {
      // 예상치 못한 에러 처리
      emit(state.copyWith(
        isLoading: false,
        resultMessage: '오류 발생\n$e',
      ));
    }
  }

  /// 주문 ID를 생성합니다
  ///
  /// Returns: "ORDER_" + 현재 타임스탬프 형식의 고유 ID
  String _generateOrderId() {
    return 'ORDER_${DateTime.now().millisecondsSinceEpoch}';
  }

  /// 결제 결과 엔티티를 처리하고 상태를 업데이트합니다
  ///
  /// [entity] Mapper를 통해 변환된 결제 결과 엔티티
  ///
  /// Entity의 상태값에 따라 적절한 메시지를 생성합니다:
  /// - SUCCESS: 결제 성공
  /// - CANCELLED: 사용자가 결제 취소
  /// - FAILED: 결제 실패
  /// - ERROR: 시스템 에러 (앱 미설치, 타임아웃 등)
  void _handlePaymentResult(PaymentResult entity) {
    String resultMessage;

    if (entity.isSuccess) {
      // 결제 성공
      resultMessage = '결제 성공\n${entity.message}';
      if (entity.approvalNumber != null) {
        resultMessage += '\n승인번호: ${entity.approvalNumber}';
      }
      if (entity.timestamp != null) {
        // DateTime을 사용자 친화적인 형식으로 표시
        final formattedTime = _formatDateTime(entity.timestamp!);
        resultMessage += '\n결제 시간: $formattedTime';
      }
    } else if (entity.isCancelled) {
      // 사용자가 결제 취소
      resultMessage = '결제 취소\n사용자가 결제를 취소했습니다';
    } else if (entity.isFailed) {
      // 결제 실패 (승인 거부 등)
      resultMessage = '결제 실패\n${entity.message}';
    } else if (entity.isError) {
      // 시스템 에러 처리
      resultMessage = _getErrorMessage(
        entity.errorCode ?? 'UNKNOWN',
        entity.message,
      );
    } else {
      // 알 수 없는 응답
      resultMessage = '알 수 없는 응답\n${entity.message}';
    }

    // 최종 상태 업데이트
    emit(state.copyWith(
      isLoading: false,
      resultMessage: resultMessage,
    ));
  }

  /// DateTime을 사용자 친화적인 형식으로 변환합니다
  ///
  /// [dateTime] 변환할 DateTime
  ///
  /// Returns: "2025년 01월 20일 14시 30분" 형식의 문자열
  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.year}년 '
        '${dateTime.month.toString().padLeft(2, '0')}월 '
        '${dateTime.day.toString().padLeft(2, '0')}일 '
        '${dateTime.hour.toString().padLeft(2, '0')}시 '
        '${dateTime.minute.toString().padLeft(2, '0')}분';
  }

  /// 에러 코드에 따른 사용자 친화적인 메시지를 생성합니다
  ///
  /// [code] 에러 코드 (APP_NOT_INSTALLED, TIMEOUT 등)
  /// [message] 원본 에러 메시지
  ///
  /// Returns: 한글로 된 사용자 친화적인 에러 메시지
  String _getErrorMessage(String code, String message) {
    switch (code) {
      case 'APP_NOT_INSTALLED':
      // 결제 앱이 설치되지 않음
        return '결제 앱 미설치\n$message';

      case 'LAUNCH_FAILED':
      // 결제 앱 실행 실패
        return '앱 실행 실패\n$message';

      case 'INVALID_RESPONSE':
      // 잘못된 응답 수신
        return '잘못된 응답\n$message';

      case 'TIMEOUT':
      // 결제 시간 초과 (5분)
        return '시간 초과\n결제 앱 응답을 받지 못했습니다';

      case 'NO_ACTIVITY':
      // Activity가 없음 (Android 전용)
        return '앱 오류\n$message';

      case 'INVALID_PARAMS':
      // 잘못된 파라미터
        return '잘못된 파라미터\n$message';

      default:
      // 기타 에러
        return '오류 발생\n$code: $message';
    }
  }

  /// 결제 금액 유효성을 검증합니다
  ///
  /// [value] 검증할 금액 문자열
  ///
  /// Returns:
  /// - null: 유효한 경우
  /// - String: 에러 메시지
  String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return '결제 금액을 입력해주세요';
    }

    // 추가 검증: 숫자인지, 0보다 큰지 확인
    final amount = int.tryParse(value);
    if (amount == null || amount <= 0) {
      return '올바른 금액을 입력해주세요';
    }

    return null;
  }

  /// 카드번호 유효성을 검증합니다
  ///
  /// [value] 검증할 카드번호 (공백 포함 가능)
  ///
  /// Returns:
  /// - null: 유효한 경우
  /// - String: 에러 메시지
  ///
  /// 카드번호 규칙:
  /// - 공백 제거 후 14~19자리 숫자여야 함
  String? validateCardNumber(String? value) {
    if (value == null || value.isEmpty) {
      return '카드번호를 입력해주세요';
    }

    // 공백 제거 후 검증
    final cardNumber = value.replaceAll(RegExp(r'\s+'), '');

    if (cardNumber.length < 14 || cardNumber.length > 19) {
      return '올바른 카드번호를 입력해주세요 (14-19자리)';
    }

    // 추가 검증: 숫자만 포함하는지 확인
    if (!RegExp(r'^\d+$').hasMatch(cardNumber)) {
      return '카드번호는 숫자만 입력 가능합니다';
    }

    return null;
  }

  /// 결제 이력을 조회합니다 (향후 확장용)
  ///
  /// [transactionId] 조회할 거래 ID
  ///
  /// Returns: 조회된 결제 결과 엔티티 또는 null
  Future<PaymentResult?> getPaymentHistory(String transactionId) async {
    // Datasource를 통해 DTO 조회
    final dto = await _datasource.getPaymentInfo(transactionId);

    if (dto == null) return null;

    // Mapper를 통해 DTO -> Entity 변환
    return PaymentMapper.toEntity(dto);
  }

  /// 결제를 취소합니다 (향후 확장용)
  ///
  /// [transactionId] 취소할 거래 ID
  ///
  /// Returns: 취소 성공 여부
  Future<bool> cancelPayment(String transactionId) async {
    return await _datasource.cancelPayment(transactionId);
  }
}