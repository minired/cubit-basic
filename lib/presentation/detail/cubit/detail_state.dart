import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/mock_repository.dart';
import '../../../domain/entities/item.dart';

part 'detail_state.freezed.dart';

@freezed
class DetailState with _$DetailState {
  const factory DetailState({
    Item? item,
    @Default(false) bool notFound,
    @Default(true) bool isLoading,
  }) = _DetailState;
}
