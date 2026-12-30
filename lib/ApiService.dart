import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:practices/Model.dart';

class Apiservice {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

    Future<List<Model>> getPosts() async {
    final response = await dio.get('/posts');

    return (response.data as List).map((json) => Model.fromjson(json)).toList();
  }

    Future <Model> getPost(int id) async{
    final response = await dio.get('/posts/$id');
      return Model.fromjson(response.data);
      }

  Future<Model> createPost({
    required String title,
    required String body,
  }) async {
    final response = await dio.post(
      '/posts',
      data: {
        'userId': 1,
        'title': title,
        'body': body,
      },
    );

    return Model.fromjson(response.data);
  }
}
