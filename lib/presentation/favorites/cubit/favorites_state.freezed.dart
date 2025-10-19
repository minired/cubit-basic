// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FavoritesState {
  Set<String> get favoriteIds => throw _privateConstructorUsedError;
  List<Item> get allItems =>
      throw _privateConstructorUsedError; // 결제 패턴과 동일한 구조 필드 (UI 변경 없이 내부 구조만 통일)
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isTestMode => throw _privateConstructorUsedError;
  String get resultMessage => throw _privateConstructorUsedError;

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FavoritesStateCopyWith<FavoritesState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FavoritesStateCopyWith<$Res> {
  factory $FavoritesStateCopyWith(
    FavoritesState value,
    $Res Function(FavoritesState) then,
  ) = _$FavoritesStateCopyWithImpl<$Res, FavoritesState>;
  @useResult
  $Res call({
    Set<String> favoriteIds,
    List<Item> allItems,
    bool isLoading,
    bool isTestMode,
    String resultMessage,
  });
}

/// @nodoc
class _$FavoritesStateCopyWithImpl<$Res, $Val extends FavoritesState>
    implements $FavoritesStateCopyWith<$Res> {
  _$FavoritesStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? favoriteIds = null,
    Object? allItems = null,
    Object? isLoading = null,
    Object? isTestMode = null,
    Object? resultMessage = null,
  }) {
    return _then(
      _value.copyWith(
            favoriteIds: null == favoriteIds
                ? _value.favoriteIds
                : favoriteIds // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            allItems: null == allItems
                ? _value.allItems
                : allItems // ignore: cast_nullable_to_non_nullable
                      as List<Item>,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            isTestMode: null == isTestMode
                ? _value.isTestMode
                : isTestMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            resultMessage: null == resultMessage
                ? _value.resultMessage
                : resultMessage // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FavoritesStateImplCopyWith<$Res>
    implements $FavoritesStateCopyWith<$Res> {
  factory _$$FavoritesStateImplCopyWith(
    _$FavoritesStateImpl value,
    $Res Function(_$FavoritesStateImpl) then,
  ) = __$$FavoritesStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Set<String> favoriteIds,
    List<Item> allItems,
    bool isLoading,
    bool isTestMode,
    String resultMessage,
  });
}

/// @nodoc
class __$$FavoritesStateImplCopyWithImpl<$Res>
    extends _$FavoritesStateCopyWithImpl<$Res, _$FavoritesStateImpl>
    implements _$$FavoritesStateImplCopyWith<$Res> {
  __$$FavoritesStateImplCopyWithImpl(
    _$FavoritesStateImpl _value,
    $Res Function(_$FavoritesStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? favoriteIds = null,
    Object? allItems = null,
    Object? isLoading = null,
    Object? isTestMode = null,
    Object? resultMessage = null,
  }) {
    return _then(
      _$FavoritesStateImpl(
        favoriteIds: null == favoriteIds
            ? _value._favoriteIds
            : favoriteIds // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        allItems: null == allItems
            ? _value._allItems
            : allItems // ignore: cast_nullable_to_non_nullable
                  as List<Item>,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        isTestMode: null == isTestMode
            ? _value.isTestMode
            : isTestMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        resultMessage: null == resultMessage
            ? _value.resultMessage
            : resultMessage // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$FavoritesStateImpl extends _FavoritesState {
  const _$FavoritesStateImpl({
    final Set<String> favoriteIds = const <String>{},
    final List<Item> allItems = const <Item>[],
    this.isLoading = false,
    this.isTestMode = false,
    this.resultMessage = '즐겨찾기 대기 중',
  }) : _favoriteIds = favoriteIds,
       _allItems = allItems,
       super._();

  final Set<String> _favoriteIds;
  @override
  @JsonKey()
  Set<String> get favoriteIds {
    if (_favoriteIds is EqualUnmodifiableSetView) return _favoriteIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_favoriteIds);
  }

  final List<Item> _allItems;
  @override
  @JsonKey()
  List<Item> get allItems {
    if (_allItems is EqualUnmodifiableListView) return _allItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allItems);
  }

  // 결제 패턴과 동일한 구조 필드 (UI 변경 없이 내부 구조만 통일)
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isTestMode;
  @override
  @JsonKey()
  final String resultMessage;

  @override
  String toString() {
    return 'FavoritesState(favoriteIds: $favoriteIds, allItems: $allItems, isLoading: $isLoading, isTestMode: $isTestMode, resultMessage: $resultMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FavoritesStateImpl &&
            const DeepCollectionEquality().equals(
              other._favoriteIds,
              _favoriteIds,
            ) &&
            const DeepCollectionEquality().equals(other._allItems, _allItems) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isTestMode, isTestMode) ||
                other.isTestMode == isTestMode) &&
            (identical(other.resultMessage, resultMessage) ||
                other.resultMessage == resultMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_favoriteIds),
    const DeepCollectionEquality().hash(_allItems),
    isLoading,
    isTestMode,
    resultMessage,
  );

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FavoritesStateImplCopyWith<_$FavoritesStateImpl> get copyWith =>
      __$$FavoritesStateImplCopyWithImpl<_$FavoritesStateImpl>(
        this,
        _$identity,
      );
}

abstract class _FavoritesState extends FavoritesState {
  const factory _FavoritesState({
    final Set<String> favoriteIds,
    final List<Item> allItems,
    final bool isLoading,
    final bool isTestMode,
    final String resultMessage,
  }) = _$FavoritesStateImpl;
  const _FavoritesState._() : super._();

  @override
  Set<String> get favoriteIds;
  @override
  List<Item> get allItems; // 결제 패턴과 동일한 구조 필드 (UI 변경 없이 내부 구조만 통일)
  @override
  bool get isLoading;
  @override
  bool get isTestMode;
  @override
  String get resultMessage;

  /// Create a copy of FavoritesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FavoritesStateImplCopyWith<_$FavoritesStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
