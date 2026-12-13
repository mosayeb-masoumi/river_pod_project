
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/entities/profile_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/repositories/profile_repository.dart';

class GetProfilesUsecase {
  const GetProfilesUsecase(this._repository);
  final ProfileRepository _repository;

  List<ProfileEntity> call() => _repository.getProfiles();
}