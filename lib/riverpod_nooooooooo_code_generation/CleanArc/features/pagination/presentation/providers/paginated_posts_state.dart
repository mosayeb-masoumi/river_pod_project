import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/entities/post_entity.dart';

class PaginatedPostsState {
  final List<dynamic> list;
  final int skip;
  final int limit;
  final bool isLoadingMore;
  final bool hasMore;

  const PaginatedPostsState({
    required this.list,
    required this.skip,
    required this.limit,
    required this.isLoadingMore,
    required this.hasMore,
  });

  PaginatedPostsState copyWith({
    List<dynamic>? list,
    int? skip,
    int? limit,
    bool? isLoadingMore,
    bool? hasMore,
  }) {
    return PaginatedPostsState(
      list: list ?? this.list,
      skip: skip ?? this.skip,
      limit: limit ?? this.limit,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
