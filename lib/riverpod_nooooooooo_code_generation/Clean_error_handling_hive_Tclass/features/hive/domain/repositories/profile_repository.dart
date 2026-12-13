import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/entities/profile_entity.dart';

abstract interface class ProfileRepository {
  List<ProfileEntity> getProfiles();
  Future<void> addOrUpdate(ProfileEntity profile);
  Future<void> delete(String id);
}