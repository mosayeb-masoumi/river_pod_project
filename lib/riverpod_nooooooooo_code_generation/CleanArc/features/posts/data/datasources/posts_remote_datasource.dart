import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/data/models/post_model.dart';
import 'package:dio/dio.dart';


abstract interface class PostsRemoteDataSource {
  Future<List<PostModel>> getPosts();
}

class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  final Dio _dio;
  const PostsRemoteDataSourceImpl(this._dio);

  @override
  Future<List<PostModel>> getPosts() async{

    try{
      final response = await _dio.get<List<dynamic>>('/posts');
      final data = response.data;

      if (data == null) {
        throw const FormatException('Posts response is null');
      }

      return data.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException('Invalid post format');
        }

        return PostModel.fromJson(item);
      }).toList();

    }catch(e){
      throw Exception('مشکل در اتصال به شبکه: $e');
    }
  }

}
