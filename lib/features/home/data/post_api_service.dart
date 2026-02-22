import 'dart:async';

import 'package:chopper/chopper.dart';

part 'post_api_service.chopper.dart';

@ChopperApi(baseUrl: '/posts')
abstract class PostApiService extends ChopperService {
  static PostApiService create([ChopperClient? client]) =>
      _$PostApiService(client);

  @Get()
  Future<Response<List<dynamic>>> getPosts();

  @Get(path: '/{id}')
  Future<Response<dynamic>> getPost(@Path('id') int id);
}
