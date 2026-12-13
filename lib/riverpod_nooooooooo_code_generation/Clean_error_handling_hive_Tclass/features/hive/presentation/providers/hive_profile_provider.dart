
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/core/database/app_database.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/data/datasources/profile_local_datasource.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/data/repositories/profile_repository_impl.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/entities/profile_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/repositories/profile_repository.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/usecases/add_or_update_profile_usecase.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/usecases/delete_profile_usecase.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/usecases/get_profiles_usecase.dart';


final appDatabaseProvider = Provider<AppDatabase>((ref) {
  throw StateError('AppDatabase باید در main.dart به ProviderScope داده شود.');
});

final profileDatasourceProvider = Provider<ProfileLocalDatasource>((ref) {
  return ProfileLocalDatasourceImpl(ref.watch(appDatabaseProvider));
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(ref.watch(profileDatasourceProvider));
});

final getProfilesUsecaseProvider = Provider<GetProfilesUsecase>((ref) {
  return GetProfilesUsecase(ref.watch(profileRepositoryProvider));
});

final addOrUpdateProfileUsecaseProvider = Provider<AddOrUpdateProfileUsecase>((ref) {
  return AddOrUpdateProfileUsecase(ref.watch(profileRepositoryProvider));
});

final deleteProfileUsecaseProvider = Provider<DeleteProfileUsecase>((ref) {
  return DeleteProfileUsecase(ref.watch(profileRepositoryProvider));
});


final hiveProfileProvider = NotifierProvider<ProfilesNotifier , List<ProfileEntity>>(ProfilesNotifier.new);
class ProfilesNotifier  extends Notifier<List<ProfileEntity>>{
  @override
  List<ProfileEntity> build() {
    return ref.watch(getProfilesUsecaseProvider)();
  }

  Future<void> addOrUpdate(ProfileEntity profile) async{
    await ref.read(addOrUpdateProfileUsecaseProvider)(profile);
    state = ref.read(getProfilesUsecaseProvider)();
  }

  Future<void> deleteProfile(String id) async {
    await ref.read(deleteProfileUsecaseProvider)(id);
    state = ref.read(getProfilesUsecaseProvider)();
  }
}