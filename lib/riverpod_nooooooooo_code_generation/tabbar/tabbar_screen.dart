import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/tabbar/tabbar_item.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/tabbar/tabbar_provider.dart';

class TabbarScreen extends StatefulWidget {
  const TabbarScreen({super.key});

  @override
  State<TabbarScreen> createState() => _TabbarScreenState();
}

class _TabbarScreenState extends State<TabbarScreen> with SingleTickerProviderStateMixin{

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('دو تب با AsyncNotifier'),
        bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'تب اول'),
              Tab(text: 'تب دوم'),
            ]),
      ),

      body: TabBarView(
          controller: _tabController,
          children: [

            _TabListView(
              provider: firstTabNotifierProvider,
              onItemClick:(ref , id) async {
                // صدا زدن متد در کلاس Notifier
                final message = await ref.read(firstTabNotifierProvider.notifier).getItemDetail(id);
                if(context.mounted){
                  _showResultBottomSheet(context, message);
                }
              }
            ),

            _TabListView(
                provider: secondTabNotifier,
                onItemClick: (ref, id) async {
                  // صدا زدن متد در کلاس Notifier
                  final message = await ref.read(firstTabNotifierProvider.notifier).getItemDetail(id);
                  if(context.mounted){
                    _showResultBottomSheet(context, message);
                  }
                },)

          ]),

    );
  }


  void _showResultBottomSheet(BuildContext context, String text){
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
         ),
        builder: (context) {
          return SafeArea(child: Container(
            padding: const EdgeInsets.all(24),
            height: 180,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'پیام دریافتی از Provider:',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ));
        },
    );
  }

}

class _TabListView extends ConsumerWidget{

  final AsyncNotifierProvider<dynamic , List<TabBarItem>> provider ;
  final void Function(WidgetRef ref , int id) onItemClick;

  const _TabListView({required this.provider , required this.onItemClick});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final state = ref.watch(provider);

    return state.when(
        data: (data) {
          return ListView.separated(
              itemBuilder: (context, index) {
                final item = data[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${item.id}'),
                  ),
                  title: Text(item.title),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // ارسال کلیک و id به متد ناتیفایر
                    onItemClick(ref , item.id);
                  },

                );

              },
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemCount: data.length
          );
        },
        error: (err, stack) => Center(
          child: Text('خطا: $err'),
        ),
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}




