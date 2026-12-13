import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/data/datasources/paginated_posts_remote_datasource.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/data/repositories/paginated_posts_repository_impl.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/repositories/paginated_posts_repository.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/usecases/get_paginated_posts_usecase.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/presentation/providers/paginated_posts_state.dart' show PaginatedPostsState;


//********************************************* start providers ***********************************/

//provide dio
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  ref.onDispose(() {
    dio.close(force: true);
  });

  return dio;
},);

// provide remote datasource
final paginatedRemoteDataSourceProvider  = Provider<PaginatedPostsRemoteDatasource>((ref) {
  return PaginatedPostsRemoteDatasourceImpl(ref.watch(dioProvider));
},);

//provide repository
final paginatedRepositoryProvider = Provider<PaginatedPostsRepository>((ref) {
  return PaginatedPostsRepositoryImpl(ref.read(paginatedRemoteDataSourceProvider));
},);

//provide usecase
final getPaginatedPostsUseCaseProvider  = Provider<GetPaginatedPostsUsecase>((ref) {
    return GetPaginatedPostsUsecase(ref.read(paginatedRepositoryProvider));
},);


//********************************************* finish providers ***********************************/


class PaginatedPostsNotifier  extends AsyncNotifier<PaginatedPostsState> {
   final int _limit = 10;

  @override
  FutureOr<PaginatedPostsState> build() async{
    return _fetchInitial();
  }

  Future<PaginatedPostsState> _fetchInitial() async {
    final usecase = ref.read(getPaginatedPostsUseCaseProvider);
    final result = await usecase.call(limit: _limit, skip: 0);

    return PaginatedPostsState(
      list: result.posts ,
      skip: 0,
      limit: _limit,
      isLoadingMore: false,
      hasMore: result.hasMore,
    );
  }

   // لود کردن صفحه بعدی هنگام اسکرول به پایین
  Future<void> loadMore() async {
    final currentState = state.value;
    if (currentState == null || currentState.isLoadingMore || !currentState.hasMore) {
      return;
    }

    // علامت‌گذاری برای لودینگ انتهای لیست
    state = AsyncValue.data(currentState.copyWith(isLoadingMore: true));
    try{
      final nextSkip = currentState.skip + currentState.limit;
      final usecase = ref.read(getPaginatedPostsUseCaseProvider);
      final result = await usecase.call(limit: _limit, skip: nextSkip);

      state = AsyncValue.data(currentState.copyWith(
        list: [...currentState.list, ...result.posts],
        skip: nextSkip,
        isLoadingMore: false,
        hasMore: result.hasMore,
      ));

    }catch(e , st){
      // در صورت بروز خطا در لود صفحه بعد، لودینگ را متوقف می‌کنیم اما پست‌های قبلی حفظ می‌شوند
      state = AsyncValue.data(currentState.copyWith(isLoadingMore: false));
   
    }

  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchInitial(),);
  }

}

                                                     //class name             //returned data
final paginatedPostsProvider  = AsyncNotifierProvider<PaginatedPostsNotifier , PaginatedPostsState>(PaginatedPostsNotifier.new);