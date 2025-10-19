import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/mock_repository.dart';
import 'detail_state.dart';


class DetailCubit extends Cubit<DetailState> {
  final MockRepository _repository;

  DetailCubit(this._repository) : super(const DetailState());

  Future<void> load(String id) async {
    emit(const DetailState(isLoading: true));

    // 로딩 시뮬레이션
    await Future.delayed(const Duration(milliseconds: 300));

    final item = _repository.getItemById(id);

    if (item == null) {
      emit(state.copyWith(notFound: true, isLoading: false));
    } else {
      emit(state.copyWith(item: item, notFound: false, isLoading: false));
    }
  }
}