import 'package:equatable/equatable.dart';
import 'package:practices/Model.dart';

enum PostStatus {
  initial,
  loading,
  success,
  failure,
}

class PostState extends Equatable {
  final PostStatus status;
  final List<Model> posts;
  final String error;

  const PostState({
    this.status = PostStatus.initial,
    this.posts = const [],
    this.error = '',
  });

  PostState copyWith({
    PostStatus? status,
    List<Model>? posts,
    String? error,
  }) {
    return PostState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [
    status,
    posts,
    error,
  ];
}