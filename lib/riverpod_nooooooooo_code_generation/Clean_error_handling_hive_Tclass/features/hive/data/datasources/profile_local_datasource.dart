

import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/core/database/app_database.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/data/models/hive_profile_model.dart';

abstract interface class ProfileLocalDatasource {
  List<Profile> getProfiles();

  Future<void> addOrUpdate(Profile profile);

  Future<void> delete(String id);
}

class ProfileLocalDatasourceImpl implements ProfileLocalDatasource {
  final AppDatabase _database;

  ProfileLocalDatasourceImpl(this._database);

  @override
  Future<void> addOrUpdate(Profile profile) async {
    await _database.addOrUpdateProfile(profile);
  }

  @override
  Future<void> delete(String id) async {
     await _database.deleteProfile(id);
  }

  @override
  List<Profile> getProfiles() {
    return _database.getProfiles();
  }
}
