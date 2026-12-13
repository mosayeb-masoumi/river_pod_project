
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/data/datasources/post_clean_remote_datasource.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_repository.dart';

class PostCleanRepositoryImpl implements PostCleanRepository {
  final PostCleanRemoteDatasource _datasource;

  const PostCleanRepositoryImpl(this._datasource);

  @override
  Future<List<PostCleanEntity>> getPosts() async {
    final response = await _datasource.getPosts();
    return response.map((model) => model.toEntity()).toList();
  }
}
