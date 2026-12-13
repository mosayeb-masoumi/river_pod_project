import 'package:flutter_riverpod/flutter_riverpod.dart';

// لیست اولیه داده‌ها
final peopleProvider = Provider<List<Person>>((ref) {
  return const [
    Person(id: 1, name: 'Ali', age: 25),
    Person(id: 2, name: 'Sara', age: 30),
    Person(id: 3, name: 'Reza', age: 28),
    Person(id: 4, name: 'Maryam', age: 22),
    Person(id: 5, name: 'Alireza', age: 35),
    Person(id: 6, name: 'Sahar', age: 27),
  ];
});


final searchQueryProvider = NotifierProvider.autoDispose<SearchQueryNotifier , String>(SearchQueryNotifier.new);
class SearchQueryNotifier extends Notifier<String>{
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

final searchedPeopleProvider = NotifierProvider<SearchedPeopleNotifier , List<Person>>(SearchedPeopleNotifier.new);
class SearchedPeopleNotifier extends Notifier<List<Person>>{
  @override
  List<Person> build() {

    // ۱. گوش دادن همزمان به داده‌ها و متن جستجو
    final personList = ref.watch(peopleProvider);

    // when use watch "«
    // هر زمان مقدار searchQueryProvider تغییر کرد، من را باخبر کن و متد build() من را دوباره اجرا کن.»"
    final query = ref.watch(searchQueryProvider);

    if(query.isEmpty){
      return personList;
    }
   // ۳. فیلتر بهینه
    return personList.where((person) => person.name.toLowerCase().contains(query.toLowerCase()),).toList();
  }

  Future<String> getItemDetail(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return 'Details for person $id';
  }

}




// // class name   returned data  input data
// final searchedPeopleProvider = NotifierProvider.autoDispose.family<SearchNotifier , List<Person> , String>(SearchNotifier.new);
// class SearchNotifier extends Notifier<List<Person>> {
//   // آرگومانِ family (متن جستجو) اینجا از طریق سازنده دریافت و ذخیره می‌شود
//   final String query;
//   SearchNotifier(this.query);
//
//   @override
//   List<Person> build() {
//     // خواندن لیست اولیه افراد
//     final peopleList = ref.read(peopleProvider);
//     final normalizedQuery = query.trim().toLowerCase();
//
//     if (normalizedQuery.isEmpty) {
//       return peopleList;
//     }
//
//     // فیلتر کردن بر اساس ورودی family
//     return peopleList.where((person) {
//       return person.name.toLowerCase().contains(normalizedQuery);
//     }).toList(growable: false);
//
//   }
//
//   Future<String> getItemDetails(int id) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     return 'this is item $id';
//   }
//
// }





class Person {
  final int id;
  final String name;
  final int age;

  const Person({
    required this.id,
    required this.name,
    required this.age,
  });
}