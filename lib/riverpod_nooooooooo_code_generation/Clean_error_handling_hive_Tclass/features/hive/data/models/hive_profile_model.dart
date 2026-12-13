import 'package:hive/hive.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/domain/entities/profile_entity.dart';

class Profile {
  const Profile({
    required this.id,
    required this.name,
    required this.age,
    required this.books,
  });

  final String id;
  final String name;
  final int age;
  final List<String> books;

  ProfileEntity toEntity() => ProfileEntity(
        id: id,
        name: name,
        age: age,
        books: List<String>.of(books),
      );

  factory Profile.fromEntity(ProfileEntity entity) => Profile(
        id: entity.id,
        name: entity.name,
        age: entity.age,
        books: List<String>.of(entity.books),
      );
}

class ProfileAdapter extends TypeAdapter<Profile> {
  @override
  final int typeId = 1; /////////// so important to be unique

  @override
  Profile read(BinaryReader reader) {
    return Profile(
      id: reader.readString(),
      name: reader.readString(),
      age: reader.readInt(),
      books: reader.readList().cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Profile profile) {
    writer.writeString(profile.id);
    writer.writeString(profile.name);
    writer.writeInt(profile.age);
    writer.writeList(profile.books);
  }
}
