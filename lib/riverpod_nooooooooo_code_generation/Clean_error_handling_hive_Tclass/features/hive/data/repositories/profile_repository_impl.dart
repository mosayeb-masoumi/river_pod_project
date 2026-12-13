

import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/data/datasources/profile_local_datasource.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/data/models/hive_profile_model.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/entities/profile_entity.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDatasource _datasource;
  const ProfileRepositoryImpl(this._datasource);

  @override
  Future<void> addOrUpdate(ProfileEntity profile) async{
    await _datasource.addOrUpdate(Profile.fromEntity(profile));
  }

  @override
  Future<void> delete(String id) async{
    await _datasource.delete(id);
  }

  @override
  List<ProfileEntity> getProfiles()  {
   return _datasource
       .getProfiles()
       .map((profile) => profile.toEntity())
       .toList();
  }

}