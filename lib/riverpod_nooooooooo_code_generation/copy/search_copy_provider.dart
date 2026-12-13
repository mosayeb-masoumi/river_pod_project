
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/search/search_provider.dart';

final peopleCopyProvider = Provider<List<Person>>((ref) {
  return const [
    Person(id: 1, name: 'Ali', age: 25),
    Person(id: 2, name: 'Sara', age: 30),
    Person(id: 3, name: 'Reza', age: 28),
    Person(id: 4, name: 'Maryam', age: 22),
    Person(id: 5, name: 'Alireza', age: 35),
    Person(id: 6, name: 'Sahar', age: 27),
  ];
},);



final searchCopyQueryProvider = NotifierProvider.autoDispose<SearchCopyQueryProvider , String>(SearchCopyQueryProvider.new);
class SearchCopyQueryProvider extends Notifier<String> {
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


final searchedCopyPeopleProvider = NotifierProvider.autoDispose<SearchedCopyPeopleProvider , List<Person>>(SearchedCopyPeopleProvider.new);
class SearchedCopyPeopleProvider extends Notifier<List<Person>>{
  @override
  List<Person> build() {
   var personList = ref.watch(peopleCopyProvider);
   return personList;
  }

  void update(){
    String query = ref.read(searchCopyQueryProvider);

    final normalizedQuery = query.trim().toLowerCase();
    var personList = ref.read(peopleCopyProvider);
    if(normalizedQuery.isEmpty){
      state = personList;
      return;
    }

    final filteredPerson = personList.where((person) => person.name.toLowerCase().contains(normalizedQuery),).toList();
    state = filteredPerson;

  }

}