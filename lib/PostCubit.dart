
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practices/Cubit%20State.dart';
import 'package:practices/Model.dart';
import 'package:practices/PostRepository.dart';

class Postcubit extends Cubit<PostState> {
  final Postrepository repository;

  Postcubit(this.repository) : super(const PostState());

  // GET POSTS
  Future<void> fetchPosts() async {
    if (isClosed) return;

    emit(state.copyWith(
      status: PostStatus.loading,
      error: '',
    ));

    try {
      final posts = await repository.getPosts();

      if (isClosed) return;

      emit(state.copyWith(
        status: PostStatus.success,
        posts: posts,
        error: '',
      ));
    } catch (e) {
      if (isClosed) return;

      emit(state.copyWith(
        status: PostStatus.failure,
        error: e.toString(),
      ));
    }
  }

  // GET SINGLE POST
  Future<Model?> fetchSinglePost(int id) async {
    try {
      return await repository.getPost(id);
    } catch (e) {
      if (isClosed) return null;

      emit(state.copyWith(
        status: PostStatus.failure,
        error: e.toString(),
      ));

      return null;
    }
  }

  // CREATE POST
  Future<bool> addPost({
    required String title,
    required String body,
  }) async {
    try {
      print("ADD POST STARTED");

      final post = await repository.createPost(
        title: title,
        body: body,
      );

      print("API RESPONSE: ${post.title}");

      if (isClosed) {
        print("CUBIT IS CLOSED");
        return false;
      }

      final updatedPosts = List<Model>.from(state.posts);

      updatedPosts.insert(0, post);

      emit(state.copyWith(
        status: PostStatus.success,
        posts: updatedPosts,
        error: '',
      ));

      print("POST ADDED TO STATE");

      return true;

    } catch (e) {
      print("ADD POST ERROR: $e");

      if (isClosed) return false;

      emit(state.copyWith(
        status: PostStatus.failure,
        error: e.toString(),
      ));

      return false;
    }
  }
}
