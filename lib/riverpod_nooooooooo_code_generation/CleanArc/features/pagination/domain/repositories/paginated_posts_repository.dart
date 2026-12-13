import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/entities/paginated_posts_entity.dart';

abstract interface class PaginatedPostsRepository {
  Future<PaginatedPostsEntity> getPaginatedPosts({required int limit , required int skip});

}