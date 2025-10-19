// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_result_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentResultDtoImpl _$$PaymentResultDtoImplFromJson(
  Map<String, dynamic> json,
) => _$PaymentResultDtoImpl(
  status: json['status'] as String,
  message: json['message'] as String,
  transactionId: json['transactionId'] as String?,
  approvalNumber: json['approvalNumber'] as String?,
  timestamp: (json['timestamp'] as num?)?.toInt(),
  amount: json['amount'] as String?,
  orderId: json['orderId'] as String?,
  errorCode: json['errorCode'] as String?,
);

Map<String, dynamic> _$$PaymentResultDtoImplToJson(
  _$PaymentResultDtoImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'transactionId': instance.transactionId,
  'approvalNumber': instance.approvalNumber,
  'timestamp': instance.timestamp,
  'amount': instance.amount,
  'orderId': instance.orderId,
  'errorCode': instance.errorCode,
};

_$PaymentRequestDtoImpl _$$PaymentRequestDtoImplFromJson(
  Map<String, dynamic> json,
) => _$PaymentRequestDtoImpl(
  amount: json['amount'] as String,
  orderId: json['orderId'] as String,
  productName: json['productName'] as String,
  testMode: json['testMode'] as bool,
  cardNumber: json['cardNumber'] as String,
);

Map<String, dynamic> _$$PaymentRequestDtoImplToJson(
  _$PaymentRequestDtoImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'orderId': instance.orderId,
  'productName': instance.productName,
  'testMode': instance.testMode,
  'cardNumber': instance.cardNumber,
};
