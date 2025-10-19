import '../domain/entities/item.dart';

class MockRepository {
  // Mock 데이터
  final Map<String, Item> _items = {
    'A001': Item(
      id: 'A001',
      title: 'Alpha Product',
      description: 'First mock item for testing',
    ),
    'B002': Item(
      id: 'B002',
      title: 'Beta Product',
      description: 'Second mock item for testing',
    ),
    'QR-777': Item(
      id: 'QR-777',
      title: 'QR Demo Item',
      description: 'Scanned via QR code scanner',
    ),
    'C003': Item(
      id: 'C003',
      title: 'Gamma Product',
      description: 'Third mock item for search',
    ),
  };

  /// ID로 아이템 조회
  Item? getItemById(String id) => _items[id];

  /// 모든 아이템 반환
  List<Item> getAll() => _items.values.toList(growable: false);

  /// 검색 (제목 또는 ID에 검색어 포함)
  List<Item> search(String query) {
    if (query.trim().isEmpty) return getAll();

    final lowerQuery = query.toLowerCase();
    return _items.values.where((item) {
      return item.id.toLowerCase().contains(lowerQuery) ||
          item.title.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}