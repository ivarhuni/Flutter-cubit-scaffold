import 'package:chopper/chopper.dart';
import 'package:get_it/get_it.dart';

import '../../features/home/cubit/home_cubit.dart';
import '../../features/home/data/post_api_service.dart';
import '../../features/home/data/post_repository.dart';
import '../api/api_client.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Core
  getIt.registerLazySingleton<ChopperClient>(() => createApiClient());

  // Services
  getIt.registerLazySingleton<PostApiService>(
    () => getIt<ChopperClient>().getService<PostApiService>(),
  );

  // Repositories
  getIt.registerLazySingleton<PostRepository>(
    () => PostRepository(getIt<PostApiService>()),
  );

  // Cubits
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(getIt<PostRepository>()),
  );
}

void disposeDependencies() {
  getIt<ChopperClient>().dispose();
  getIt.reset();
}
