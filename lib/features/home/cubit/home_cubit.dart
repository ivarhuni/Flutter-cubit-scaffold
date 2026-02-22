import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/post_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final PostRepository _repository;

  HomeCubit(this._repository) : super(const HomeState());

  Future<void> loadPosts() async {
    emit(state.copyWith(status: HomeStatus.loading));

    try {
      final posts = await _repository.getPosts();
      emit(state.copyWith(status: HomeStatus.success, posts: posts));
    } on Exception catch (e) {
      emit(state.copyWith(
        status: HomeStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> refresh() async {
    await loadPosts();
  }
}
