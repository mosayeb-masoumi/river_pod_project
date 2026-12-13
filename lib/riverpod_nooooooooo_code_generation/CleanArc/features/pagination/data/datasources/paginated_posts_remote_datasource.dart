import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/data/models/paginated_posts_response_model.dart';
import 'package:dio/dio.dart';

abstract interface class PaginatedPostsRemoteDatasource {
  Future<PaginatedPostsResponseModel> getPaginatedPosts({required int limit , required int skip});
}

class PaginatedPostsRemoteDatasourceImpl implements PaginatedPostsRemoteDatasource {
  final Dio _dio;
  const PaginatedPostsRemoteDatasourceImpl(this._dio);

  @override
  Future<PaginatedPostsResponseModel> getPaginatedPosts({required int limit, required int skip}) async{

    try{
      final response = await _dio.get<Map<String , dynamic>>(
        '/posts',
        queryParameters: {'limit': limit, 'skip': skip},
      );

      final data = response.data;
      if (data == null) {
        throw const FormatException('Paginated posts response is null');
      }

      return PaginatedPostsResponseModel.fromJson(data);
    }catch(e){
      throw Exception('مشکل در اتصال به شبکه یا دریافت صفحه جدید: $e');
    }

  }

}