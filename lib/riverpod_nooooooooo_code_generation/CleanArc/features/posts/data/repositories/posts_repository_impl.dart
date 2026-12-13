import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/domain/entities/post_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/data/datasources/posts_remote_datasource.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/domain/repositories/posts_repository.dart';

class PostsRepositoryImpl implements PostsRepository{
  final PostsRemoteDataSource _remoteDataSource;
  const PostsRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<PostEntity>> getPosts() async {
    final models = await _remoteDataSource.getPosts();

    return models
        .map((model) => model.toEntity())
        .toList(growable: false);
  }

}