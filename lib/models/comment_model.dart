class CommentModel {

  int id, postid;
  String name, email, body;

  CommentModel({
    required this.id,
    required this.postid,
    required this.name,
    required this.email,
    required this.body
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'], 
      postid: json['postId'], 
      name: json['name'], 
      email: json['email'], 
      body: json['body']
      );
  }
}