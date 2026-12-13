import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/copy/search_copy_new_provider.dart';

class SearchCopyNewScreen extends ConsumerStatefulWidget {
  const SearchCopyNewScreen({super.key});

  @override
  ConsumerState<SearchCopyNewScreen> createState() =>
      _SearchCopyNewScreenState();
}

class _SearchCopyNewScreenState extends ConsumerState<SearchCopyNewScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchQuery = ref.watch(searchQueryNewProvider);
    final searchedPeople = ref.watch(searchedPeopleNewProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('People Search'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: (value) {
                ref.read(searchQueryNewProvider.notifier).update(value);
              },
              decoration: InputDecoration(
                  labelText: "Search by name",
                  hintText: 'For example: Ali',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchQuery.isEmpty
                      ? null
                      : IconButton(
                          icon: Icon(Icons.clear),
                          onPressed: () {
                            searchController.clear();
                            ref.read(searchQueryNewProvider.notifier).clear();
                          },
                        ),
                border: const OutlineInputBorder(),
              ),
            ),

            Expanded(
              child: ListView.builder(
                  itemCount: searchedPeople.length,
                  itemBuilder: (context, index) {
                    final person = searchedPeople[index];
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text(person.name.substring(0,1).toUpperCase()),
                      ),
                      title: Text(person.name),
                      subtitle: Text('Age: ${person.age}'),
                      onTap: () {

                      },
                    );
                  },),
            )
          ],
        ),
      ),
    );
  }
}
