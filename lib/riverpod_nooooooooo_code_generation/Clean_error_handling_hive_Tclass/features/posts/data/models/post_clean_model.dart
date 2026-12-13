
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_entity.dart';

class PostCleanModel {
  final int userId;
  final int id;
  final String title;
  final String body;

  const PostCleanModel(
      {required this.id,
      required this.userId,
      required this.title,
      required this.body});

  factory PostCleanModel.fromJson(Map<String, dynamic> json) {
    return PostCleanModel(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  PostCleanEntity toEntity() {
    return PostCleanEntity(userId: userId, id: id, title: title, body: body);
  }
}
