
class Model {
  final int id;
  final int userId;
  final String title;
  final String body ;

  Model({required this.title , required this.body , required this.id , required this.userId, });

  // ignore: empty_constructor_bodies
  factory Model.fromjson(Map<String, dynamic>json){
    return Model(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'title': title,
      'body': body,
    };
  }
}
