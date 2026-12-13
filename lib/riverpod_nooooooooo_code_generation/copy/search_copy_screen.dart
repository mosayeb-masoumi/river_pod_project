import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/copy/search_copy_provider.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/search/search_provider.dart';

class SearchCopyScreen extends ConsumerStatefulWidget {
  const SearchCopyScreen({super.key});

  @override
  ConsumerState<SearchCopyScreen> createState() => _SearchCopyScreenState();
}

class _SearchCopyScreenState extends ConsumerState<SearchCopyScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchQuery = ref.watch(searchCopyQueryProvider);
    // final searchedPerson = ref.watch(searchedCopyPeopleProvider(searchQuery));
    final List<Person> searchedPerson = ref.watch(searchedCopyPeopleProvider);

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
                ref.read(searchCopyQueryProvider.notifier).update(value);
                ref.read(searchedCopyPeopleProvider.notifier).update();
              },
              decoration: InputDecoration(
                labelText: 'Search by name',
                hintText: 'For example: Ali',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          searchController.clear();
                          // ref.read(searchQueryProvider.notifier).state = "";  // if use StateProvider
                          ref.read(searchCopyQueryProvider.notifier).clear();
                        },
                        icon: const Icon(Icons.clear),
                      ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: searchedPerson.isEmpty
                  ? const Center(
                      child: Text('No person found'),
                    )
                  : ListView.builder(
                      itemCount: searchedPerson.length,
                      itemBuilder: (context, index) {
                        final person = searchedPerson[index];
                        return ListTile(
                          leading: CircleAvatar(
                            child:
                                Text(person.name.substring(0, 1).toUpperCase()),
                          ),
                          title: Text(person.name),
                          subtitle: Text('Age: ${person.age}'),
                          onTap: () {},
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
