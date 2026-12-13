
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/book_store/book_model.dart';

final bookProvider = Provider<List<BookModel>>((ref) {
   return const [
     BookModel(id: 1, name: "History", count: 0 , basePrice: 1000 , totalPrice : 0),
     BookModel(id: 2, name: "Medical", count: 0 , basePrice: 1500 , totalPrice : 0),
     BookModel(id: 3, name: "Science", count: 0 , basePrice: 2000 , totalPrice : 0),
   ];
},);


final addRemoveBookProvider = NotifierProvider<AddRemoveBookNotifier , List<BookModel>>(AddRemoveBookNotifier.new);

class AddRemoveBookNotifier extends Notifier<List<BookModel>>{
  @override
  List<BookModel> build() {
   // از from وقتی استفاده می‌کنیم که می‌خواهیم از خروجی یک مجموعهٔ دیگر، لیست بسازیم.
    final bookList =  List<BookModel>.from(ref.read(bookProvider));
    return bookList;
  }

  void addBook(int index){

    if(index < 0) return;

    final oldBook = state[index];
    final newCount = oldBook.count + 1 ;
    final updateBook = BookModel(
        id: oldBook.id,
        name: oldBook.name,
        count: newCount,
        basePrice: oldBook.basePrice,
        totalPrice: oldBook.basePrice * newCount
    );

    //از of وقتی استفاده می‌کنیم که از یک لیست مشخص، مانند state فعلی، کپی بگیریم.
    //	لیست جدیدی از عناصر state بساز
    final updatedList = List<BookModel>.of(state);
    updatedList[index] = updateBook;
    state = updatedList;

  }

  void removeBook(int index){
    if(index < 0) return;
    final oldBook = state[index];
    // تعداد نباید از صفر کمتر شود.
    if(oldBook.count == 0) return;
    final newCount = oldBook.count - 1;
    final updateBook = BookModel(
        id: oldBook.id,
        name: oldBook.name,
        count: newCount,
        basePrice: oldBook.basePrice,
        totalPrice: oldBook.basePrice * newCount
    );
    final updatedList = List<BookModel>.of(state);
    updatedList[index] = updateBook;
    state = updatedList;

  }

  void clearBooks(){
    state = [];
    state = ref.read(bookProvider);
  }

}



final totalCartItemsProvider = NotifierProvider<TotalCartItemNotifier , TotalCartItem>(TotalCartItemNotifier.new);
class TotalCartItemNotifier extends Notifier<TotalCartItem>{
  @override
  TotalCartItem build() {
    final bookList = List<BookModel>.from(ref.watch(addRemoveBookProvider));
    int totalCounts = 0;
    double totalPrice = 0 ;
    for(final book in bookList){
       totalCounts += book.count;
       totalPrice += book.totalPrice;
    }

    return TotalCartItem(totalCount: totalCounts, totalPrice: totalPrice);
  }

}



class TotalCartItem {
  int totalCount = 0;
  double totalPrice = 0;
  TotalCartItem({required this.totalCount , required this.totalPrice});
}