import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'search_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchQuery = ref.watch(searchQueryProvider);
    final searchedPeople = ref.watch(searchedPeopleProvider);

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
                ref.read(searchQueryProvider.notifier).update(value);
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
                          ref.read(searchQueryProvider.notifier).clear();
                        },
                        icon: const Icon(Icons.clear),
                      ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: searchedPeople.isEmpty
                  ? const Center(
                      child: Text('No person found'),
                    )
                  : ListView.builder(
                      itemCount: searchedPeople.length,
                      itemBuilder: (context, index) {
                        final person = searchedPeople[index];
                        return ListTile(
                          leading: CircleAvatar(
                            child:
                                Text(person.name.substring(0, 1).toUpperCase()),
                          ),
                          title: Text(person.name),
                          subtitle: Text('Age: ${person.age}'),
                          onTap: () {
                            // فراخوانی متد getItemDetails با شناسه اختصاصی
                            _showPersonDetails(searchQuery, person.id);
                          },
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }

  // متد نمایش جزییات از طریق فراخوانی متد داخل Notifier
  Future<void> _showPersonDetails(String currentQuery, int id) async {

    final details = await ref.read(searchedPeopleProvider.notifier).getItemDetail(id);

    if (!mounted) return;

    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.info_outline, size: 40, color: Colors.blue),
              const SizedBox(height: 12),
              Text(
                details,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
