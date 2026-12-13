import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/presentation/providers/paginated_posts_provider.dart';

class PaginatedPostsScreen extends ConsumerStatefulWidget {
  const PaginatedPostsScreen({super.key});

  @override
  ConsumerState<PaginatedPostsScreen> createState() =>
      _PaginatedPostsScreenState();
}

class _PaginatedPostsScreenState extends ConsumerState<PaginatedPostsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // وقتی به 200 پیکسلی انتهای لیست رسیدیم، صفحه بعد را فراخوانی کن
      ref.read(paginatedPostsProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final postsState = ref.watch(paginatedPostsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagination Posts (Clean Arc)'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () =>
                ref.read(paginatedPostsProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: postsState.when(
        data: (state) {
          if (state.list.isEmpty) {
            return const Center(child: Text('پستی یافت نشد'));
          }

          return RefreshIndicator(
              onRefresh: () =>
                  ref.read(paginatedPostsProvider.notifier).refresh(),
              child: ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.all(12),
                itemBuilder: (context, index) {
                 // اگر به آخرین آیتم رسیدیم و در حال لود صفحه بعد هستیم
                  if(index >= state.list.length){
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  final post = state.list[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text("${post.id}"),),
                    title: Text("${post.title}" , maxLines: 2, overflow: TextOverflow.ellipsis,),
                    subtitle: Text(post.body , maxLines: 2, overflow: TextOverflow.ellipsis),
                  );
                },
                separatorBuilder: (context, index) => const Divider(),
                itemCount: state.list.length +
                    (state.hasMore
                        ? 1
                        : 0), // اگر هنوز صفحه بعدی وجود داشته باشد، یک آیتم اضافه برای لودینگ انتهای لیست در نظر می‌گیریم
              ));
        },
        error: (error, stack) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('خطا: $error'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () =>
                    ref.read(paginatedPostsProvider.notifier).refresh(),
                child: const Text('تلاش مجدد'),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
