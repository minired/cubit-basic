import '../models/payment_result_dto.dart';
import '../../domain/entities/payment_result.dart';

/// 결제 데이터 변환 클래스 (Mapper)
///
/// DTO(Data Transfer Object)와 Entity(Domain Model) 간의 변환을 담당합니다.
///
/// 역할:
/// - Data Layer(DTO)와 Domain Layer(Entity)의 분리
/// - 데이터 변환 로직 중앙화
/// - 타입 안정성 보장
/// - 계층 간 의존성 격리
///
/// 사용 패턴:
/// ```dart
/// // DTO -> Entity 변환
/// PaymentResultDto dto = await datasource.processPayment(...);
/// PaymentResult entity = PaymentMapper.toEntity(dto);
///
/// // Entity -> DTO 변환 (역방향)
/// PaymentResultDto dto = PaymentMapper.toDto(entity);
/// ```
class PaymentMapper {
  /// DTO를 Entity로 변환합니다
  ///
  /// [dto] 네이티브 플랫폼으로부터 받은 결제 결과 DTO
  ///
  /// Returns: 비즈니스 로직에서 사용할 결제 결과 엔티티
  ///
  /// 변환 과정:
  /// - 타임스탬프를 밀리초에서 DateTime으로 변환
  /// - null 값 처리 및 기본값 설정
  /// - 데이터 정규화 및 검증
  ///
  /// 예시:
  /// ```dart
  /// final dto = PaymentResultDto(
  ///   status: 'SUCCESS',
  ///   message: '결제 완료',
  ///   timestamp: 1705737600000,
  /// );
  ///
  /// final entity = PaymentMapper.toEntity(dto);
  /// print(entity.timestamp); // DateTime(2025, 1, 20, ...)
  /// ```
  static PaymentResult toEntity(PaymentResultDto dto) {
    return PaymentResult(
      status: dto.status,
      message: dto.message,
      transactionId: dto.transactionId,
      approvalNumber: dto.approvalNumber,
      // 밀리초 타임스탬프를 DateTime으로 변환
      timestamp: dto.timestamp != null
          ? DateTime.fromMillisecondsSinceEpoch(dto.timestamp!)
          : null,
      amount: dto.amount,
      orderId: dto.orderId,
      errorCode: dto.errorCode,
    );
  }

  /// Entity를 DTO로 변환합니다 (역방향)
  ///
  /// [entity] 도메인 엔티티
  ///
  /// Returns: 네이티브로 전송할 수 있는 DTO
  ///
  /// 사용 케이스:
  /// - 결제 이력을 로컬 저장소에 저장할 때
  /// - 결제 결과를 서버로 전송할 때 (향후 확장)
  /// - 결제 정보를 캐싱할 때
  ///
  /// 예시:
  /// ```dart
  /// final entity = PaymentResult(
  ///   status: 'SUCCESS',
  ///   timestamp: DateTime.now(),
  /// );
  ///
  /// final dto = PaymentMapper.toDto(entity);
  /// // JSON으로 직렬화하여 저장 가능
  /// final json = dto.toJson();
  /// ```
  static PaymentResultDto toDto(PaymentResult entity) {
    return PaymentResultDto(
      status: entity.status,
      message: entity.message,
      transactionId: entity.transactionId,
      approvalNumber: entity.approvalNumber,
      // DateTime을 밀리초 타임스탬프로 변환
      timestamp: entity.timestamp?.millisecondsSinceEpoch,
      amount: entity.amount,
      orderId: entity.orderId,
      errorCode: entity.errorCode,
    );
  }

  /// 결제 요청 DTO를 생성합니다
  ///
  /// [amount] 결제 금액 (문자열 형태, 예: "10000")
  /// [orderId] 주문 고유 식별자
  /// [productName] 상품명
  /// [testMode] 테스트 모드 여부
  /// [cardNumber] 카드번호 (평문, 숫자만)
  ///
  /// Returns: 네이티브로 전송할 결제 요청 DTO
  ///
  /// 사용 예시:
  /// ```dart
  /// final request = PaymentMapper.createRequest(
  ///   amount: '10000',
  ///   orderId: 'ORDER_123456789',
  ///   productName: '테스트 상품',
  ///   testMode: true,
  ///   cardNumber: '1234567890123456',
  /// );
  ///
  /// final result = await datasource.processPayment(request);
  /// ```
  ///
  static PaymentRequestDto createRequest({
    required String amount,
    required String orderId,
    required String productName,
    required bool testMode,
    required String cardNumber,
  }) {
    return PaymentRequestDto(
      amount: amount,
      orderId: orderId,
      productName: productName,
      testMode: testMode,
      cardNumber: cardNumber,
    );
  }

  /// 여러 DTO를 Entity 리스트로 변환합니다
  ///
  /// [dtoList] 변환할 DTO 리스트
  ///
  /// Returns: Entity 리스트
  ///
  /// 사용 케이스:
  /// - 결제 이력 목록 조회 시 (향후 확장)
  /// - 대량의 결제 데이터를 처리할 때
  ///
  /// 예시:
  /// ```dart
  /// final List<PaymentResultDto> dtos = await datasource.getPaymentHistory();
  /// final List<PaymentResult> entities = PaymentMapper.toEntityList(dtos);
  ///
  /// // Entity의 비즈니스 로직 활용
  /// final successfulPayments = entities.where((e) => e.isSuccess).toList();
  /// ```
  static List<PaymentResult> toEntityList(List<PaymentResultDto> dtoList) {
    return dtoList.map((dto) => toEntity(dto)).toList();
  }

  /// 여러 Entity를 DTO 리스트로 변환합니다
  ///
  /// [entityList] 변환할 Entity 리스트
  ///
  /// Returns: DTO 리스트
  ///
  /// 사용 케이스:
  /// - 결제 이력을 저장소에 일괄 저장할 때
  /// - 서버로 대량 데이터 전송할 때
  ///
  /// 예시:
  /// ```dart
  /// final List<PaymentResult> entities = [...]; // 도메인 로직 처리 후
  /// final List<PaymentResultDto> dtos = PaymentMapper.toDtoList(entities);
  ///
  /// // JSON으로 변환하여 저장
  /// final jsonList = dtos.map((dto) => dto.toJson()).toList();
  /// await storage.saveAll(jsonList);
  /// ```
  static List<PaymentResultDto> toDtoList(List<PaymentResult> entityList) {
    return entityList.map((entity) => toDto(entity)).toList();
  }

  /// DTO의 유효성을 검증합니다 (선택적 헬퍼)
  ///
  /// [dto] 검증할 DTO
  ///
  /// Returns: 유효하면 true, 그렇지 않으면 false
  ///
  /// 검증 규칙:
  /// - status는 비어있지 않아야 함
  /// - SUCCESS인 경우 transactionId 필수
  /// - ERROR인 경우 errorCode 필수
  ///
  static bool validateDto(PaymentResultDto dto) {
    // 기본 필수 필드 검증
    if (dto.status.isEmpty) {
      return false;
    }

    // 성공 응답의 경우 추가 검증
    if (dto.status == 'SUCCESS') {
      if (dto.transactionId == null || dto.transactionId!.isEmpty) {
        return false;
      }
    }

    // 에러 응답의 경우 추가 검증
    if (dto.status == 'ERROR') {
      if (dto.errorCode == null || dto.errorCode!.isEmpty) {
        return false;
      }
    }

    return true;
  }

  /// Entity의 유효성을 검증합니다 (선택적 헬퍼)
  ///
  /// [entity] 검증할 Entity
  ///
  /// Returns: 유효하면 true, 그렇지 않으면 false
  ///
  static bool validateEntity(PaymentResult entity) {
    // 기본 필수 필드 검증
    if (entity.status.isEmpty) {
      return false;
    }

    // 성공 응답의 경우 추가 검증
    if (entity.isSuccess) {
      if (entity.transactionId == null || entity.transactionId!.isEmpty) {
        return false;
      }
    }

    // 에러 응답의 경우 추가 검증
    if (entity.isError) {
      if (entity.errorCode == null || entity.errorCode!.isEmpty) {
        return false;
      }
    }

    return true;
  }
}