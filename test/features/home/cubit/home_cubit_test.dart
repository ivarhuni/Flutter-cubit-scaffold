import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:flutter_quickstart/features/home/cubit/home_cubit.dart';
import 'package:flutter_quickstart/features/home/cubit/home_state.dart';
import 'package:flutter_quickstart/features/home/data/models/post.dart';
import 'package:flutter_quickstart/features/home/data/post_repository.dart';

class MockPostRepository extends Mock implements PostRepository {}

void main() {
  late MockPostRepository repository;

  setUp(() {
    repository = MockPostRepository();
  });

  group('HomeCubit', () {
    final posts = [
      const Post(id: 1, userId: 1, title: 'Test Post', body: 'Body'),
      const Post(id: 2, userId: 1, title: 'Another Post', body: 'Body 2'),
    ];

    blocTest<HomeCubit, HomeState>(
      'emits [loading, success] when loadPosts succeeds',
      build: () {
        when(() => repository.getPosts()).thenAnswer((_) async => posts);
        return HomeCubit(repository);
      },
      act: (cubit) => cubit.loadPosts(),
      expect: () => [
        const HomeState(status: HomeStatus.loading),
        HomeState(status: HomeStatus.success, posts: posts),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'emits [loading, failure] when loadPosts fails',
      build: () {
        when(() => repository.getPosts())
            .thenThrow(Exception('Network error'));
        return HomeCubit(repository);
      },
      act: (cubit) => cubit.loadPosts(),
      expect: () => [
        const HomeState(status: HomeStatus.loading),
        isA<HomeState>()
            .having((s) => s.status, 'status', HomeStatus.failure)
            .having((s) => s.errorMessage, 'errorMessage', isNotNull),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'emits [loading, success] on refresh',
      build: () {
        when(() => repository.getPosts()).thenAnswer((_) async => posts);
        return HomeCubit(repository);
      },
      act: (cubit) => cubit.refresh(),
      expect: () => [
        const HomeState(status: HomeStatus.loading),
        HomeState(status: HomeStatus.success, posts: posts),
      ],
    );
  });
}
