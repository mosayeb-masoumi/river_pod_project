import 'package:dio/dio.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/comon/exception/safe_api_call.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/data/models/post_clean_model.dart';

abstract interface class PostCleanRemoteDatasource {
  Future<List<PostCleanModel>> getPosts();
}

class PostCleanRemoteDatasourceImpl implements PostCleanRemoteDatasource {

  final Dio _dio;
  const PostCleanRemoteDatasourceImpl(this._dio);

  @override
  Future<List<PostCleanModel>> getPosts() async {

    return SafeApiCall.guard(() async {
      final response = await _dio.get<List<dynamic>>('/posts');
      final data = response.data;

      if (data == null) {
        throw const FormatException();
      }

      return data.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException();
        }
        return PostCleanModel.fromJson(item);
      }).toList();

    },);

    // try{
    //   final response = await _dio.get<List<dynamic>>('/postss');
    //   final data = response.data;
    //
    //   if (data == null) {
    //     throw const FormatException('Posts response is null');
    //   }
    //
    //   return data.map((item) {
    //     if (item is! Map<String, dynamic>) {
    //       throw const FormatException('Invalid post format');
    //     }
    //
    //     return PostCleanModel.fromJson(item);
    //   }).toList();
    //
    // }catch(e){
    //   throw Exception('مشکل در اتصال به شبکه: $e');
    // }



  }

}