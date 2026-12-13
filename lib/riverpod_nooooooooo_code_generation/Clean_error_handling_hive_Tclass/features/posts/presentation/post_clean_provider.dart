
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/data/datasources/post_clean_remote_datasource.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/data/repositories/post_clean_repository_impl.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_repository.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/domain/posts/post_clean_usecase.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/comon/network/dio_provider.dart';

//provide datasource
final postCleanRemoteDatasource = Provider<PostCleanRemoteDatasource>((ref) {
  final dio = ref.watch(dioProvider);
  return PostCleanRemoteDatasourceImpl(dio);
},);

// provide repository
final postCleanRepositoryProvider = Provider<PostCleanRepository>((ref) {
  return PostCleanRepositoryImpl(ref.watch(postCleanRemoteDatasource));
},);

// provide usecase
final postCleanUsecaseProvider = Provider<PostCleanUsecase>((ref) {
   return PostCleanUsecase(ref.watch(postCleanRepositoryProvider));
},);



final postListProvide = AsyncNotifierProvider<PostListNotifier , List<PostCleanEntity>>(PostListNotifier.new , retry: (retryCount, error) => null,);
class PostListNotifier extends AsyncNotifier<List<PostCleanEntity>>{

  @override
  FutureOr<List<PostCleanEntity>> build() async{
    final getPosts = ref.read(postCleanUsecaseProvider);
    return  await getPosts();
  }

  Future<void> refreshPosts() async {
    state = AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final getPosts = ref.read(postCleanUsecaseProvider);
      return await getPosts();
    },);
  }

}