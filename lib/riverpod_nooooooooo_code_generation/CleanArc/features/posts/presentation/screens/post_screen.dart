import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/presentation/providers/posts_provider.dart';

class PostPureScreen extends ConsumerWidget  {
  const PostPureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsState = ref.watch(postsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: postsState.isLoading
                ? null
                : () {
              ref.read(postsProvider.notifier).refreshPosts();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),


      body:  postsState.when(
          data: (posts) {
            if (posts.isEmpty) {
              return const Center(
                child: Text('پستی وجود ندارد'),
              );
            }

            return RefreshIndicator(
                onRefresh: () {
                  return ref
                      .read(postsProvider.notifier)
                      .refreshPosts();
                },
                child: ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text('${post.id}'),
                        ),
                        title: Text(
                          post.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          post.body,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    },
                  separatorBuilder: (context, index) {
                    return const Divider();
                  },
                    itemCount: posts.length,
                ));

          },
        error: (error, stackTrace) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('خطا در دریافت پست‌ها'),
                  const SizedBox(height: 8),
                  Text(
                    error.toString(),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      ref
                          .read(postsProvider.notifier)
                          .refreshPosts();
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('تلاش دوباره'),
                  ),
                ],
              ),
            ),
          );
        },
        loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),

    );
  }

}
