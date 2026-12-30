import 'package:practices/ApiService.dart';
import 'package:practices/Model.dart';

class Postrepository {
  final Apiservice apiservice;
  Postrepository(this.apiservice);
  Future<List<Model>> getPosts() {
    return apiservice.getPosts();
  }

  Future<Model> getPost(int id) {
    return apiservice.getPost(id);
  }

  Future<Model> createPost({
    required String title,
    required String body,
  }) {
    return apiservice.createPost(
      title: title,
      body: body,
    );
  }

}