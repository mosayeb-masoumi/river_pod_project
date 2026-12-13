import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/domain/repositories/posts_repository.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/domain/entities/post_entity.dart';



class GetPostsUsecase {
  final PostsRepository _repository;
  const GetPostsUsecase(this._repository);

  Future<List<PostEntity>> call(){
    return _repository.getPosts();
  }
}