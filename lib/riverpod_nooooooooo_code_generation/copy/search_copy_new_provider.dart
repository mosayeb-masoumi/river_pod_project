
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../search/search_provider.dart';

final peopleNewProvider = Provider<List<Person>>((ref) {
  return [
    Person(id: 1, name: 'Ali', age: 25),
    Person(id: 2, name: 'Sara', age: 30),
    Person(id: 3, name: 'Reza', age: 28),
    Person(id: 4, name: 'Maryam', age: 22),
    Person(id: 5, name: 'Alireza', age: 35),
    Person(id: 6, name: 'Sahar', age: 27),
  ];
},);


final searchQueryNewProvider = NotifierProvider<SearchQueryNewNotifier , String>(SearchQueryNewNotifier.new);
class SearchQueryNewNotifier extends Notifier<String>{
  @override
  String build() {
   return '';
  }

  void update(String value){
    state = value;
  }
   void clear(){
    state = '';
   }
}

final searchedPeopleNewProvider = NotifierProvider<SearchedPeopleNewProvider , List<Person>>(SearchedPeopleNewProvider.new);
class SearchedPeopleNewProvider extends Notifier<List<Person>>{
  @override
  List<Person> build() {
    final personList = ref.watch(peopleNewProvider);
    final query = ref.watch(searchQueryNewProvider);

    String normalizeQuery = query.toLowerCase().trim();

    if(normalizeQuery.isEmpty){
      return personList;
    }

    return personList.where((person) => person.name.toLowerCase().contains(normalizeQuery) ,).toList();
  }

  Future<String> getItemData(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return 'Details for person $id';
  }
}