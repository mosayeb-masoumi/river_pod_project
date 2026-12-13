import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/data/datasources/paginated_posts_remote_datasource.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/entities/paginated_posts_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/domain/repositories/paginated_posts_repository.dart';

class PaginatedPostsRepositoryImpl implements PaginatedPostsRepository{

  final PaginatedPostsRemoteDatasource _remoteDatasource;
  const PaginatedPostsRepositoryImpl(this._remoteDatasource);

  @override
  Future<PaginatedPostsEntity> getPaginatedPosts({required int limit, required int skip}) async {

    final responseModel = await _remoteDatasource.getPaginatedPosts(limit: limit, skip: skip);

    final entities = responseModel.posts.map((model) => model.toEntity(),).toList(growable: false);


    // تشخیص اینکه آیا صفحه بعدی وجود دارد یا خیر
    final loadedCount = responseModel.skip + entities.length;
    final hasMore = loadedCount < responseModel.total;

    return PaginatedPostsEntity(
        posts: entities,
        total: responseModel.total,
        hasMore: hasMore
    );

  }


}