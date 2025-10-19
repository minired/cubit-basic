// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_result_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PaymentResultDto _$PaymentResultDtoFromJson(Map<String, dynamic> json) {
  return _PaymentResultDto.fromJson(json);
}

/// @nodoc
mixin _$PaymentResultDto {
  /// 결제 상태
  /// - SUCCESS: 결제 성공
  /// - CANCELLED: 사용자가 취소
  /// - FAILED: 결제 실패 (승인 거부 등)
  /// - ERROR: 시스템 에러 (앱 미설치, 타임아웃 등)
  String get status => throw _privateConstructorUsedError;

  /// 결과 메시지
  /// 사용자에게 표시할 메시지 또는 에러 설명
  String get message => throw _privateConstructorUsedError;

  /// 거래 고유 식별자 (성공 시에만 존재)
  String? get transactionId => throw _privateConstructorUsedError;

  /// 승인 번호 (성공 시에만 존재)
  String? get approvalNumber => throw _privateConstructorUsedError;

  /// 결제 완료 시간 (밀리초 단위 타임스탬프, 성공 시에만 존재)
  int? get timestamp => throw _privateConstructorUsedError;

  /// 결제 금액 (성공 시에만 존재)
  String? get amount => throw _privateConstructorUsedError;

  /// 주문 ID (성공 시에만 존재)
  String? get orderId => throw _privateConstructorUsedError;

  /// 에러 코드 (에러 시에만 존재)
  /// - APP_NOT_INSTALLED: 결제 앱 미설치
  /// - LAUNCH_FAILED: 앱 실행 실패
  /// - TIMEOUT: 시간 초과
  /// - NO_ACTIVITY: Activity 없음
  /// - INVALID_PARAMS: 잘못된 파라미터
  /// - INVALID_RESPONSE: 잘못된 응답
  String? get errorCode => throw _privateConstructorUsedError;

  /// Serializes this PaymentResultDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentResultDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentResultDtoCopyWith<PaymentResultDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentResultDtoCopyWith<$Res> {
  factory $PaymentResultDtoCopyWith(
    PaymentResultDto value,
    $Res Function(PaymentResultDto) then,
  ) = _$PaymentResultDtoCopyWithImpl<$Res, PaymentResultDto>;
  @useResult
  $Res call({
    String status,
    String message,
    String? transactionId,
    String? approvalNumber,
    int? timestamp,
    String? amount,
    String? orderId,
    String? errorCode,
  });
}

/// @nodoc
class _$PaymentResultDtoCopyWithImpl<$Res, $Val extends PaymentResultDto>
    implements $PaymentResultDtoCopyWith<$Res> {
  _$PaymentResultDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentResultDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? transactionId = freezed,
    Object? approvalNumber = freezed,
    Object? timestamp = freezed,
    Object? amount = freezed,
    Object? orderId = freezed,
    Object? errorCode = freezed,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionId: freezed == transactionId
                ? _value.transactionId
                : transactionId // ignore: cast_nullable_to_non_nullable
                      as String?,
            approvalNumber: freezed == approvalNumber
                ? _value.approvalNumber
                : approvalNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            timestamp: freezed == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as int?,
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String?,
            orderId: freezed == orderId
                ? _value.orderId
                : orderId // ignore: cast_nullable_to_non_nullable
                      as String?,
            errorCode: freezed == errorCode
                ? _value.errorCode
                : errorCode // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentResultDtoImplCopyWith<$Res>
    implements $PaymentResultDtoCopyWith<$Res> {
  factory _$$PaymentResultDtoImplCopyWith(
    _$PaymentResultDtoImpl value,
    $Res Function(_$PaymentResultDtoImpl) then,
  ) = __$$PaymentResultDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String status,
    String message,
    String? transactionId,
    String? approvalNumber,
    int? timestamp,
    String? amount,
    String? orderId,
    String? errorCode,
  });
}

/// @nodoc
class __$$PaymentResultDtoImplCopyWithImpl<$Res>
    extends _$PaymentResultDtoCopyWithImpl<$Res, _$PaymentResultDtoImpl>
    implements _$$PaymentResultDtoImplCopyWith<$Res> {
  __$$PaymentResultDtoImplCopyWithImpl(
    _$PaymentResultDtoImpl _value,
    $Res Function(_$PaymentResultDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentResultDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? transactionId = freezed,
    Object? approvalNumber = freezed,
    Object? timestamp = freezed,
    Object? amount = freezed,
    Object? orderId = freezed,
    Object? errorCode = freezed,
  }) {
    return _then(
      _$PaymentResultDtoImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionId: freezed == transactionId
            ? _value.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as String?,
        approvalNumber: freezed == approvalNumber
            ? _value.approvalNumber
            : approvalNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        timestamp: freezed == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as int?,
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String?,
        orderId: freezed == orderId
            ? _value.orderId
            : orderId // ignore: cast_nullable_to_non_nullable
                  as String?,
        errorCode: freezed == errorCode
            ? _value.errorCode
            : errorCode // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentResultDtoImpl extends _PaymentResultDto {
  const _$PaymentResultDtoImpl({
    required this.status,
    required this.message,
    this.transactionId,
    this.approvalNumber,
    this.timestamp,
    this.amount,
    this.orderId,
    this.errorCode,
  }) : super._();

  factory _$PaymentResultDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentResultDtoImplFromJson(json);

  /// 결제 상태
  /// - SUCCESS: 결제 성공
  /// - CANCELLED: 사용자가 취소
  /// - FAILED: 결제 실패 (승인 거부 등)
  /// - ERROR: 시스템 에러 (앱 미설치, 타임아웃 등)
  @override
  final String status;

  /// 결과 메시지
  /// 사용자에게 표시할 메시지 또는 에러 설명
  @override
  final String message;

  /// 거래 고유 식별자 (성공 시에만 존재)
  @override
  final String? transactionId;

  /// 승인 번호 (성공 시에만 존재)
  @override
  final String? approvalNumber;

  /// 결제 완료 시간 (밀리초 단위 타임스탬프, 성공 시에만 존재)
  @override
  final int? timestamp;

  /// 결제 금액 (성공 시에만 존재)
  @override
  final String? amount;

  /// 주문 ID (성공 시에만 존재)
  @override
  final String? orderId;

  /// 에러 코드 (에러 시에만 존재)
  /// - APP_NOT_INSTALLED: 결제 앱 미설치
  /// - LAUNCH_FAILED: 앱 실행 실패
  /// - TIMEOUT: 시간 초과
  /// - NO_ACTIVITY: Activity 없음
  /// - INVALID_PARAMS: 잘못된 파라미터
  /// - INVALID_RESPONSE: 잘못된 응답
  @override
  final String? errorCode;

  @override
  String toString() {
    return 'PaymentResultDto(status: $status, message: $message, transactionId: $transactionId, approvalNumber: $approvalNumber, timestamp: $timestamp, amount: $amount, orderId: $orderId, errorCode: $errorCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentResultDtoImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.approvalNumber, approvalNumber) ||
                other.approvalNumber == approvalNumber) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.errorCode, errorCode) ||
                other.errorCode == errorCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    message,
    transactionId,
    approvalNumber,
    timestamp,
    amount,
    orderId,
    errorCode,
  );

  /// Create a copy of PaymentResultDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentResultDtoImplCopyWith<_$PaymentResultDtoImpl> get copyWith =>
      __$$PaymentResultDtoImplCopyWithImpl<_$PaymentResultDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentResultDtoImplToJson(this);
  }
}

abstract class _PaymentResultDto extends PaymentResultDto {
  const factory _PaymentResultDto({
    required final String status,
    required final String message,
    final String? transactionId,
    final String? approvalNumber,
    final int? timestamp,
    final String? amount,
    final String? orderId,
    final String? errorCode,
  }) = _$PaymentResultDtoImpl;
  const _PaymentResultDto._() : super._();

  factory _PaymentResultDto.fromJson(Map<String, dynamic> json) =
      _$PaymentResultDtoImpl.fromJson;

  /// 결제 상태
  /// - SUCCESS: 결제 성공
  /// - CANCELLED: 사용자가 취소
  /// - FAILED: 결제 실패 (승인 거부 등)
  /// - ERROR: 시스템 에러 (앱 미설치, 타임아웃 등)
  @override
  String get status;

  /// 결과 메시지
  /// 사용자에게 표시할 메시지 또는 에러 설명
  @override
  String get message;

  /// 거래 고유 식별자 (성공 시에만 존재)
  @override
  String? get transactionId;

  /// 승인 번호 (성공 시에만 존재)
  @override
  String? get approvalNumber;

  /// 결제 완료 시간 (밀리초 단위 타임스탬프, 성공 시에만 존재)
  @override
  int? get timestamp;

  /// 결제 금액 (성공 시에만 존재)
  @override
  String? get amount;

  /// 주문 ID (성공 시에만 존재)
  @override
  String? get orderId;

  /// 에러 코드 (에러 시에만 존재)
  /// - APP_NOT_INSTALLED: 결제 앱 미설치
  /// - LAUNCH_FAILED: 앱 실행 실패
  /// - TIMEOUT: 시간 초과
  /// - NO_ACTIVITY: Activity 없음
  /// - INVALID_PARAMS: 잘못된 파라미터
  /// - INVALID_RESPONSE: 잘못된 응답
  @override
  String? get errorCode;

  /// Create a copy of PaymentResultDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentResultDtoImplCopyWith<_$PaymentResultDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentRequestDto _$PaymentRequestDtoFromJson(Map<String, dynamic> json) {
  return _PaymentRequestDto.fromJson(json);
}

/// @nodoc
mixin _$PaymentRequestDto {
  /// 결제 금액 (문자열 형태)
  String get amount => throw _privateConstructorUsedError;

  /// 주문 고유 식별자
  String get orderId => throw _privateConstructorUsedError;

  /// 상품명
  String get productName => throw _privateConstructorUsedError;

  /// 테스트 모드 활성화 여부
  /// true: Mock 결제, false: 실제 결제
  bool get testMode => throw _privateConstructorUsedError;

  /// 카드번호 (숫자만, 공백 제거됨)
  /// 네이티브에서 AES-GCM으로 암호화되어 전송됩니다
  String get cardNumber => throw _privateConstructorUsedError;

  /// Serializes this PaymentRequestDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentRequestDtoCopyWith<PaymentRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentRequestDtoCopyWith<$Res> {
  factory $PaymentRequestDtoCopyWith(
    PaymentRequestDto value,
    $Res Function(PaymentRequestDto) then,
  ) = _$PaymentRequestDtoCopyWithImpl<$Res, PaymentRequestDto>;
  @useResult
  $Res call({
    String amount,
    String orderId,
    String productName,
    bool testMode,
    String cardNumber,
  });
}

/// @nodoc
class _$PaymentRequestDtoCopyWithImpl<$Res, $Val extends PaymentRequestDto>
    implements $PaymentRequestDtoCopyWith<$Res> {
  _$PaymentRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? orderId = null,
    Object? productName = null,
    Object? testMode = null,
    Object? cardNumber = null,
  }) {
    return _then(
      _value.copyWith(
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            orderId: null == orderId
                ? _value.orderId
                : orderId // ignore: cast_nullable_to_non_nullable
                      as String,
            productName: null == productName
                ? _value.productName
                : productName // ignore: cast_nullable_to_non_nullable
                      as String,
            testMode: null == testMode
                ? _value.testMode
                : testMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            cardNumber: null == cardNumber
                ? _value.cardNumber
                : cardNumber // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentRequestDtoImplCopyWith<$Res>
    implements $PaymentRequestDtoCopyWith<$Res> {
  factory _$$PaymentRequestDtoImplCopyWith(
    _$PaymentRequestDtoImpl value,
    $Res Function(_$PaymentRequestDtoImpl) then,
  ) = __$$PaymentRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String amount,
    String orderId,
    String productName,
    bool testMode,
    String cardNumber,
  });
}

/// @nodoc
class __$$PaymentRequestDtoImplCopyWithImpl<$Res>
    extends _$PaymentRequestDtoCopyWithImpl<$Res, _$PaymentRequestDtoImpl>
    implements _$$PaymentRequestDtoImplCopyWith<$Res> {
  __$$PaymentRequestDtoImplCopyWithImpl(
    _$PaymentRequestDtoImpl _value,
    $Res Function(_$PaymentRequestDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? orderId = null,
    Object? productName = null,
    Object? testMode = null,
    Object? cardNumber = null,
  }) {
    return _then(
      _$PaymentRequestDtoImpl(
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        orderId: null == orderId
            ? _value.orderId
            : orderId // ignore: cast_nullable_to_non_nullable
                  as String,
        productName: null == productName
            ? _value.productName
            : productName // ignore: cast_nullable_to_non_nullable
                  as String,
        testMode: null == testMode
            ? _value.testMode
            : testMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        cardNumber: null == cardNumber
            ? _value.cardNumber
            : cardNumber // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentRequestDtoImpl implements _PaymentRequestDto {
  const _$PaymentRequestDtoImpl({
    required this.amount,
    required this.orderId,
    required this.productName,
    required this.testMode,
    required this.cardNumber,
  });

  factory _$PaymentRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentRequestDtoImplFromJson(json);

  /// 결제 금액 (문자열 형태)
  @override
  final String amount;

  /// 주문 고유 식별자
  @override
  final String orderId;

  /// 상품명
  @override
  final String productName;

  /// 테스트 모드 활성화 여부
  /// true: Mock 결제, false: 실제 결제
  @override
  final bool testMode;

  /// 카드번호 (숫자만, 공백 제거됨)
  /// 네이티브에서 AES-GCM으로 암호화되어 전송됩니다
  @override
  final String cardNumber;

  @override
  String toString() {
    return 'PaymentRequestDto(amount: $amount, orderId: $orderId, productName: $productName, testMode: $testMode, cardNumber: $cardNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentRequestDtoImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.testMode, testMode) ||
                other.testMode == testMode) &&
            (identical(other.cardNumber, cardNumber) ||
                other.cardNumber == cardNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    amount,
    orderId,
    productName,
    testMode,
    cardNumber,
  );

  /// Create a copy of PaymentRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentRequestDtoImplCopyWith<_$PaymentRequestDtoImpl> get copyWith =>
      __$$PaymentRequestDtoImplCopyWithImpl<_$PaymentRequestDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentRequestDtoImplToJson(this);
  }
}

abstract class _PaymentRequestDto implements PaymentRequestDto {
  const factory _PaymentRequestDto({
    required final String amount,
    required final String orderId,
    required final String productName,
    required final bool testMode,
    required final String cardNumber,
  }) = _$PaymentRequestDtoImpl;

  factory _PaymentRequestDto.fromJson(Map<String, dynamic> json) =
      _$PaymentRequestDtoImpl.fromJson;

  /// 결제 금액 (문자열 형태)
  @override
  String get amount;

  /// 주문 고유 식별자
  @override
  String get orderId;

  /// 상품명
  @override
  String get productName;

  /// 테스트 모드 활성화 여부
  /// true: Mock 결제, false: 실제 결제
  @override
  bool get testMode;

  /// 카드번호 (숫자만, 공백 제거됨)
  /// 네이티브에서 AES-GCM으로 암호화되어 전송됩니다
  @override
  String get cardNumber;

  /// Create a copy of PaymentRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentRequestDtoImplCopyWith<_$PaymentRequestDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
