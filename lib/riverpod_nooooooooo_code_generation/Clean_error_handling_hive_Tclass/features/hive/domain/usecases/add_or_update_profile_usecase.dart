import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/entities/profile_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/repositories/profile_repository.dart';

class AddOrUpdateProfileUsecase {
  const AddOrUpdateProfileUsecase(this._repository);
  final ProfileRepository _repository;

  Future<void> call(ProfileEntity profile) =>
      _repository.addOrUpdate(profile);
}