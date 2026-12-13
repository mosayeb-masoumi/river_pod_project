import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_entity.dart' show PostCleanEntity;
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_repository.dart' show PostCleanRepository;

class PostCleanUsecase {

  final PostCleanRepository _repository;
  const PostCleanUsecase( this._repository);

  Future<List<PostCleanEntity>> call(){
    return _repository.getPosts();
  }

}