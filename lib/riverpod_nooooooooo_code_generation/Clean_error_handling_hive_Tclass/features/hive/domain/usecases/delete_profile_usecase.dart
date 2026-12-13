
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/repositories/profile_repository.dart';

class DeleteProfileUsecase {
  const DeleteProfileUsecase(this._repository);
  final ProfileRepository _repository;

  Future<void> call(String id) => _repository.delete(id);
}