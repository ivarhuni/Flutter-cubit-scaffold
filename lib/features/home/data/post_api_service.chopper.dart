// GENERATED CODE - DO NOT MODIFY BY HAND
// Regenerate with: dart run build_runner build

part of 'post_api_service.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$PostApiService extends PostApiService {
  _$PostApiService([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = PostApiService;

  @override
  Future<Response<List<dynamic>>> getPosts() {
    final Uri $url = client.baseUrl.resolve('/posts');
    final Request $request = Request('GET', $url, client.baseUrl);
    return client.send<List<dynamic>, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> getPost(int id) {
    final Uri $url = client.baseUrl.resolve('/posts/$id');
    final Request $request = Request('GET', $url, client.baseUrl);
    return client.send<dynamic, dynamic>($request);
  }
}
