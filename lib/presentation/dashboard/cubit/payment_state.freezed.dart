// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PaymentState {
  /// 사용자에게 표시할 결과 메시지
  ///
  /// 예시:
  /// - 초기 상태: "결제 대기 중"
  /// - 진행 중: "결제 앱 실행 중..."
  /// - 성공: "결제 성공\n승인번호: APPR_1234"
  /// - 실패: "결제 실패\n카드 승인이 거부되었습니다"
  /// - 취소: "결제 취소\n사용자가 결제를 취소했습니다"
  String get resultMessage => throw _privateConstructorUsedError;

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
  bool get isLoading => throw _privateConstructorUsedError;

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
  bool get isTestMode => throw _privateConstructorUsedError;

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentStateCopyWith<PaymentState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentStateCopyWith<$Res> {
  factory $PaymentStateCopyWith(
    PaymentState value,
    $Res Function(PaymentState) then,
  ) = _$PaymentStateCopyWithImpl<$Res, PaymentState>;
  @useResult
  $Res call({String resultMessage, bool isLoading, bool isTestMode});
}

/// @nodoc
class _$PaymentStateCopyWithImpl<$Res, $Val extends PaymentState>
    implements $PaymentStateCopyWith<$Res> {
  _$PaymentStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? resultMessage = null,
    Object? isLoading = null,
    Object? isTestMode = null,
  }) {
    return _then(
      _value.copyWith(
            resultMessage: null == resultMessage
                ? _value.resultMessage
                : resultMessage // ignore: cast_nullable_to_non_nullable
                      as String,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            isTestMode: null == isTestMode
                ? _value.isTestMode
                : isTestMode // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentStateImplCopyWith<$Res>
    implements $PaymentStateCopyWith<$Res> {
  factory _$$PaymentStateImplCopyWith(
    _$PaymentStateImpl value,
    $Res Function(_$PaymentStateImpl) then,
  ) = __$$PaymentStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String resultMessage, bool isLoading, bool isTestMode});
}

/// @nodoc
class __$$PaymentStateImplCopyWithImpl<$Res>
    extends _$PaymentStateCopyWithImpl<$Res, _$PaymentStateImpl>
    implements _$$PaymentStateImplCopyWith<$Res> {
  __$$PaymentStateImplCopyWithImpl(
    _$PaymentStateImpl _value,
    $Res Function(_$PaymentStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? resultMessage = null,
    Object? isLoading = null,
    Object? isTestMode = null,
  }) {
    return _then(
      _$PaymentStateImpl(
        resultMessage: null == resultMessage
            ? _value.resultMessage
            : resultMessage // ignore: cast_nullable_to_non_nullable
                  as String,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        isTestMode: null == isTestMode
            ? _value.isTestMode
            : isTestMode // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$PaymentStateImpl implements _PaymentState {
  const _$PaymentStateImpl({
    this.resultMessage = '결제 대기 중',
    this.isLoading = false,
    this.isTestMode = false,
  });

  /// 사용자에게 표시할 결과 메시지
  ///
  /// 예시:
  /// - 초기 상태: "결제 대기 중"
  /// - 진행 중: "결제 앱 실행 중..."
  /// - 성공: "결제 성공\n승인번호: APPR_1234"
  /// - 실패: "결제 실패\n카드 승인이 거부되었습니다"
  /// - 취소: "결제 취소\n사용자가 결제를 취소했습니다"
  @override
  @JsonKey()
  final String resultMessage;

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
  @override
  @JsonKey()
  final bool isLoading;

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
  @override
  @JsonKey()
  final bool isTestMode;

  @override
  String toString() {
    return 'PaymentState(resultMessage: $resultMessage, isLoading: $isLoading, isTestMode: $isTestMode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentStateImpl &&
            (identical(other.resultMessage, resultMessage) ||
                other.resultMessage == resultMessage) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isTestMode, isTestMode) ||
                other.isTestMode == isTestMode));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, resultMessage, isLoading, isTestMode);

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentStateImplCopyWith<_$PaymentStateImpl> get copyWith =>
      __$$PaymentStateImplCopyWithImpl<_$PaymentStateImpl>(this, _$identity);
}

abstract class _PaymentState implements PaymentState {
  const factory _PaymentState({
    final String resultMessage,
    final bool isLoading,
    final bool isTestMode,
  }) = _$PaymentStateImpl;

  /// 사용자에게 표시할 결과 메시지
  ///
  /// 예시:
  /// - 초기 상태: "결제 대기 중"
  /// - 진행 중: "결제 앱 실행 중..."
  /// - 성공: "결제 성공\n승인번호: APPR_1234"
  /// - 실패: "결제 실패\n카드 승인이 거부되었습니다"
  /// - 취소: "결제 취소\n사용자가 결제를 취소했습니다"
  @override
  String get resultMessage;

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
  @override
  bool get isLoading;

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
  @override
  bool get isTestMode;

  /// Create a copy of PaymentState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentStateImplCopyWith<_$PaymentStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
