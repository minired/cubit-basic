import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/mock_repository.dart';
import '../../domain/entities/item.dart';

part 'search_cubit.freezed.dart';

@freezed
class SearchState with _$SearchState {
  const factory SearchState({
    @Default('') String query,
    @Default([]) List<Item> results,
    @Default(false) bool isSearching,
  }) = _SearchState;
}

class SearchCubit extends Cubit<SearchState> {
  final MockRepository _repository;

  SearchCubit(this._repository) : super(const SearchState()) {
    _loadAll();
  }

  void _loadAll() {
    final items = _repository.getAll();
    emit(state.copyWith(results: items));
  }

  void search(String query) {
    emit(state.copyWith(query: query, isSearching: true));

    final results = _repository.search(query);
    emit(state.copyWith(results: results, isSearching: false));
  }

  void clear() {
    emit(const SearchState());
    _loadAll();
  }
}