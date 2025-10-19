import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/mock_repository.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final MockRepository _repository;

  FavoritesCubit(this._repository) : super(const FavoritesState()) {
    _loadItems();
  }

  void _loadItems() {
    final items = _repository.getAll();
    emit(state.copyWith(allItems: items, resultMessage: '아이템 목록 로드됨'));
  }

  // 결제 패턴 호환: 테스트 모드 토글 (UI에서 안 써도 무방)
  void toggleTestMode(bool value) {
    emit(state.copyWith(isTestMode: value));
  }

  // 기존 API 유지: UI는 그대로 사용 가능
  Future<void> toggle(String id) async {
    // 구조 통일: 로딩 시작
    emit(state.copyWith(isLoading: true, resultMessage: '즐겨찾기 처리 중...'));

    try {
      // (테스트 모드일 때만 약간 지연 — UI 변경 없음)
      if (state.isTestMode) {
        await Future.delayed(const Duration(milliseconds: 200));
      }

      final newFavorites = Set<String>.from(state.favoriteIds);
      final removed = newFavorites.remove(id);
      if (!removed) newFavorites.add(id);

      emit(state.copyWith(
        favoriteIds: newFavorites,
        isLoading: false,
        resultMessage: removed ? '즐겨찾기 제거됨' : '즐겨찾기 추가됨',
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        resultMessage: '처리 실패\n$e',
      ));
    }
  }

  bool isFavorite(String id) => state.favoriteIds.contains(id);
}