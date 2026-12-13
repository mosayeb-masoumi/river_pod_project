
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/posts_remote_datasource.dart';
import '../../data/repositories/posts_repository_impl.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/posts_repository.dart';
import '../../domain/usecases/get_posts_usecase.dart';


final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  ref.onDispose(() {
    dio.close(force: true);
  });

  return dio;
},);

// Provider مربوط به DataSource
final postsRemoteDataSourceProvider = Provider<PostsRemoteDataSource>((ref) {
  return PostsRemoteDataSourceImpl(
    ref.watch(dioProvider)
  );
},);

// Provider مربوط به Repository
final postsRepositoryProvider  = Provider<PostsRepository>((ref) {
  return PostsRepositoryImpl(ref.watch(postsRemoteDataSourceProvider));
},);

// Provider مربوط به UseCase
final getPostsUseCaseProvider  = Provider<GetPostsUsecase>((ref) {
  return GetPostsUsecase(ref.watch(postsRepositoryProvider));
},);



class PostsNotifier extends AsyncNotifier<List<PostEntity>> {

  @override
  Future<List<PostEntity>> build() async{

    final getPosts = ref.read(getPostsUseCaseProvider);
    return await getPosts();
  }

  Future<void> refreshPosts() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async{
      final getPosts = ref.read(getPostsUseCaseProvider);
      return await getPosts();
    },);
  }
}

                                          // class name
final postsProvider = AsyncNotifierProvider<PostsNotifier , List<PostEntity>>(PostsNotifier.new);
                                                          // the data tha class returned