import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Cubit State.dart';
import 'Model.dart';
import 'PostCubit.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  // ADD AND EDIT DIALOG
  void showPostDialog({Model? post}) {
    titleController.text = post?.title ?? '';
    bodyController.text = post?.body ?? '';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            post == null ? 'Add Post' : 'Update Post',
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: bodyController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Body',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () async {
                final title = titleController.text.trim();
                final body = bodyController.text.trim();

                if (title.isEmpty || body.isEmpty) {
                  return;
                }

                final cubit = context.read<Postcubit>();

                Navigator.pop(dialogContext);

                final success = await cubit.addPost(
                  title: title,
                  body: body,
                );

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? 'Post Added Successfully'
                          : 'Post Failed',
                    ),
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // DELETE POST
  Future<void> deletePost(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Post'),
          content: const Text(
            'Are you sure you want to delete this post?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm != true || !mounted) return;

    final success = await context.read<Postcubit>();

    if (!mounted) return;


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JSONPlaceholder Posts'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showPostDialog();
        },
        child: const Icon(Icons.add),
      ),

      body: BlocConsumer<Postcubit, PostState>(
        listener: (context, state) {
          if (state.status == PostStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
              ),
            );
          }
        },

        builder: (context, state) {
          // LOADING
          if (state.status == PostStatus.loading &&
              state.posts.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ERROR
          if (state.status == PostStatus.failure &&
              state.posts.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.error),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () {
                      context.read<Postcubit>().fetchPosts();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // EMPTY
          if (state.posts.isEmpty) {
            return const Center(
              child: Text('No Posts Found'),
            );
          }

          // POSTS LIST
          return RefreshIndicator(
            onRefresh: () {
              return context.read<Postcubit>().fetchPosts();
            },

            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: state.posts.length,

              itemBuilder: (context, index) {
                final post = state.posts[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),


                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${post.id}'),
                    ),

                    title: Text(
                      post.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    subtitle: Text(
                      post.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          showPostDialog(post: post);
                        } else if (value == 'delete') {
                          deletePost(post.id);
                        }
                      },

                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: 'edit',
                          child: Text('Edit'),
                        ),

                        PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}