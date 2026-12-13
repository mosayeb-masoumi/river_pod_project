import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/book_store/book_model.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/book_store/book_store_provider.dart';

class BookStoreScreen extends ConsumerStatefulWidget {
  const BookStoreScreen({super.key});

  @override
  ConsumerState<BookStoreScreen> createState() => _BookStoreScreenState();
}

class _BookStoreScreenState extends ConsumerState<BookStoreScreen> {
  @override
  Widget build(BuildContext context) {
    final bookList = ref.watch(addRemoveBookProvider);
    final totalCartItems = ref.watch(totalCartItemsProvider);
    var a = bookList;

    return Scaffold(
      appBar: AppBar(
        title: Text("Book Store"),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              ref.read(addRemoveBookProvider.notifier).clearBooks();
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: ListView.builder(
                itemCount: bookList.length,
                itemBuilder: (context, index) {
                  BookModel book = bookList[index];
                  return Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.red, width: 1),
                          borderRadius: BorderRadius.all(Radius.circular(5))),
                      child: ListTile(
                        title: Text(
                          book.name.toString(),
                          style: TextStyle(color: Colors.black),
                        ),
                        subtitle: Text(
                            "basePrice: ${book.basePrice} - totalProce: ${book.totalPrice}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                onPressed: () {
                                  ref
                                      .read(addRemoveBookProvider.notifier)
                                      .addBook(index);
                                },
                                icon: Icon(Icons.add)),
                            Text(book.count.toString()),
                            IconButton(
                                onPressed: () {
                                  ref
                                      .read(addRemoveBookProvider.notifier)
                                      .removeBook(index);
                                },
                                icon: Icon(Icons.remove)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
                flex: 1,
                child: Container(
                  color: Colors.lightGreen,
                  child: Center(
                    child: Text("Total Items: ${totalCartItems.totalCount}  - TotalPrice: ${totalCartItems.totalPrice}")

                  ),
                ))
          ],
        ),
      ),
    );
  }
}
