import 'package:equatable/equatable.dart';

import '../data/models/post.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<Post> posts;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.posts = const [],
    this.errorMessage,
  });

  HomeState copyWith({
    HomeStatus? status,
    List<Post>? posts,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, posts, errorMessage];
}
