
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/entities/post_entity.dart';

class PaginatedPostsEntity {
  final List<PostEntity> posts;
  final int total;
  final bool hasMore;

  const PaginatedPostsEntity({
    required this.posts,
    required this.total,
    required this.hasMore,
  });
}