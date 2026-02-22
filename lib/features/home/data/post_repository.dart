import 'models/post.dart';
import 'post_api_service.dart';

class PostRepository {
  final PostApiService _apiService;

  PostRepository(this._apiService);

  Future<List<Post>> getPosts() async {
    final response = await _apiService.getPosts();

    if (response.isSuccessful && response.body != null) {
      return response.body!
          .map((json) => Post.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Failed to load posts: ${response.error}');
  }

  Future<Post> getPost(int id) async {
    final response = await _apiService.getPost(id);

    if (response.isSuccessful && response.body != null) {
      return Post.fromJson(response.body as Map<String, dynamic>);
    }

    throw Exception('Failed to load post $id: ${response.error}');
  }
}
