import 'package:flutter/services.dart';
import '../models/payment_result_dto.dart';

/// 결제 플랫폼 데이터 소스
///
/// MethodChannel을 통해 네이티브 결제 플러그인과 직접 통신하는 계층입니다.
/// 플랫폼 의존성을 격리하여 테스트 가능성과 유지보수성을 높입니다.
///
/// 책임:
/// - MethodChannel 통신
/// - 네이티브 응답을 DTO로 변환
/// - 플랫폼 예외 처리
abstract class PaymentPlatformDatasource {
  /// 결제 요청을 네이티브 플랫폼으로 전송합니다
  ///
  /// [request] 결제 요청 정보
  /// Returns: 결제 결과 DTO
  /// Throws: [PlatformException] 플랫폼 통신 실패 시
  Future<PaymentResultDto> processPayment(PaymentRequestDto request);

  /// 결제 정보를 조회합니다 (향후 확장용)
  ///
  /// [transactionId] 조회할 거래 ID
  /// Returns: 결제 정보 DTO 또는 null
  Future<PaymentResultDto?> getPaymentInfo(String transactionId);

  /// 결제를 취소합니다 (향후 확장용)
  ///
  /// [transactionId] 취소할 거래 ID
  /// Returns: 취소 성공 여부
  Future<bool> cancelPayment(String transactionId);
}

/// PaymentPlatformDatasource의 실제 구현체
///
/// MethodChannel을 사용하여 Android/iOS 네이티브 코드와 통신합니다.
class PaymentPlatformDatasourceImpl implements PaymentPlatformDatasource {
  /// 네이티브 결제 플러그인과 통신하는 MethodChannel
  ///
  /// 채널명: 'com.example.payment/channel'
  /// Android: PaymentPlugin.kt에서 처리
  /// iOS: PaymentPlugin.swift에서 처리 (향후)
  static const _platform = MethodChannel('com.example.payment/channel');

  @override
  Future<PaymentResultDto> processPayment(PaymentRequestDto request) async {
    try {
      // DTO를 JSON으로 변환하여 네이티브로 전송
      final Map<String, dynamic> params = {
        'amount': request.amount,
        'orderId': request.orderId,
        'productName': request.productName,
        'testMode': request.testMode,
        'cardNumber': request.cardNumber,
      };

      // 네이티브 메서드 호출
      final dynamic rawResult = await _platform.invokeMethod(
        'launchPaymentApp',
        params,
      );

      // 동적 타입을 Map으로 안전하게 변환
      final Map<String, dynamic> resultMap =
      Map<String, dynamic>.from(rawResult as Map);

      // Map을 DTO로 변환
      return PaymentResultDto.fromJson(resultMap);

    } on PlatformException catch (e) {
      // 플랫폼 예외를 에러 DTO로 변환
      return PaymentResultDto(
        status: 'ERROR',
        message: e.message ?? '알 수 없는 오류가 발생했습니다',
        errorCode: e.code,
      );
    } catch (e) {
      // 예상치 못한 예외 처리
      return PaymentResultDto(
        status: 'ERROR',
        message: '예상치 못한 오류가 발생했습니다: $e',
        errorCode: 'UNEXPECTED',
      );
    }
  }

  @override
  Future<PaymentResultDto?> getPaymentInfo(String transactionId) async {
    try {
      final dynamic result = await _platform.invokeMethod(
        'getPaymentInfo',
        {'transactionId': transactionId},
      );

      if (result == null) return null;

      final Map<String, dynamic> resultMap =
      Map<String, dynamic>.from(result as Map);
      return PaymentResultDto.fromJson(resultMap);
    } catch (e) {
      // 조회 실패 시 null 반환
      return null;
    }
  }

  @override
  Future<bool> cancelPayment(String transactionId) async {
    try {
      final bool result = await _platform.invokeMethod(
        'cancelPayment',
        {'transactionId': transactionId},
      );
      return result;
    } catch (e) {
      // 취소 실패 시 false 반환
      return false;
    }
  }
}