import '../data/mock_repository.dart';
import 'entities/item.dart';

/// UseCase: 입력값을 검증하고 유효한 경우 아이템 정보를 반환
class NavigateIfValidUseCase {
  final MockRepository _repository;

  NavigateIfValidUseCase(this._repository);

  /// 입력된 ID가 유효한지 검증하고 아이템 반환
  /// null 반환 시 유효하지 않은 ID
  Item? call(String input) {
    // 입력값 검증
    if (input.trim().isEmpty) {
      return null;
    }

    // Repository에서 아이템 조회
    return _repository.getItemById(input.trim());
  }
}