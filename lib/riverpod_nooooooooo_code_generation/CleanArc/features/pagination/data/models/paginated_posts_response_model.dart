import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/data/models/post_model.dart';

class PaginatedPostsResponseModel {
  final List<PostModel> posts;
  final int total;
  final int skip;
  final int limit;

  const PaginatedPostsResponseModel({
    required this.posts,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory PaginatedPostsResponseModel.fromJson(Map<String, dynamic> json) {
    final list = json['posts'] as List<dynamic>;
    final postsList = list.map((item) => PostModel.fromJson(item as Map<String , dynamic>),).toList();

    return PaginatedPostsResponseModel(
        posts: postsList,
        total: json['total'] as int,
        skip: json['skip'] as int,
        limit: json['limit'] as int
    );
  }

}