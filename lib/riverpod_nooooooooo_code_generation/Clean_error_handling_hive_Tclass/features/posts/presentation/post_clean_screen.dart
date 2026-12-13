import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/comon/widgets/app_loading_overlay.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/presentation/post_clean_provider.dart' show postListProvide;

import '../../../comon/app_dialog/app_dialog.dart' show AppDialogs;


class PostCleanScreen extends ConsumerWidget {
  const PostCleanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {


    ref.listen(postListProvide, (previous, next) {
      if (!next.hasError || previous?.error == next.error) return;
      if (!context.mounted) return;
      
      AppDialogs.error(
          context,
          message: next.error.toString(),
          onRetry: () {
            if (context.mounted) {
              ref.invalidate(postListProvide);
            }
          }
      );
    },);


    final postsState = ref.watch(postListProvide);


    return AppLoadingOverlay(
      isLoading: postsState.isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Posts'),
          actions: [
            IconButton(
              tooltip: 'Refresh',
              onPressed: postsState.isLoading
                  ? null
                  : () {
                ref.read(postListProvide.notifier).refreshPosts();
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),

        body: Stack(
          children: [
            postsState.when(
              data: (posts) {
                if (posts.isEmpty) {
                  return const Center(
                    child: Text('پستی وجود ندارد'),
                  );
                }

                return ListView.separated(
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
                );

              },
              error: (error, stackTrace) => const SizedBox.shrink(),
              loading: () => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
