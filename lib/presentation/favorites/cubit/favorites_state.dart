import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/item.dart';

part 'favorites_state.freezed.dart';

@freezed
class FavoritesState with _$FavoritesState {
  const FavoritesState._();

  const factory FavoritesState({
    @Default(<String>{}) Set<String> favoriteIds,
    @Default(<Item>[]) List<Item> allItems,

    // 결제 패턴과 동일한 구조 필드 (UI 변경 없이 내부 구조만 통일)
    @Default(false) bool isLoading,
    @Default(false) bool isTestMode,
    @Default('즐겨찾기 대기 중') String resultMessage,
  }) = _FavoritesState;

  List<Item> get favoriteItems =>
      allItems.where((item) => favoriteIds.contains(item.id)).toList();
}