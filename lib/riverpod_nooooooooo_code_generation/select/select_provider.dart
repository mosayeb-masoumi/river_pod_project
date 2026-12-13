
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile {
  final String name;
  final int age;
  final String city;

  const UserProfile({required this.name, required this.age, required this.city});
}



final selectProfileProvider = NotifierProvider<SelectProfileNotifier , UserProfile>(SelectProfileNotifier.new);

class SelectProfileNotifier extends Notifier<UserProfile>{
  @override
  UserProfile build() {
    return  UserProfile(name: 'سارا', age: 25, city: 'تهران');
  }

  void changeCity(String newCity) {
    state = UserProfile(name: state.name, age: state.age, city: newCity);
  }
}