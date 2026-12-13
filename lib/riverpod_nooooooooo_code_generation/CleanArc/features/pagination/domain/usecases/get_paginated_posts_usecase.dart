import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/entities/paginated_posts_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/repositories/paginated_posts_repository.dart';

class GetPaginatedPostsUsecase {
  final PaginatedPostsRepository _repository;
  const GetPaginatedPostsUsecase(this._repository);

  Future<PaginatedPostsEntity> call({required int limit , required int skip}) {
    return _repository.getPaginatedPosts(limit: limit, skip: skip);
  }
}