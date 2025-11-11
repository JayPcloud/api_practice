import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:theme_practice/services/api_client.dart';

class CommentPage extends StatelessWidget {
  const CommentPage({super.key, required this.postId, required this.postTitle});

  final int postId;
  final String postTitle;

  @override
  Widget build(BuildContext context) {
    final apiClient = Get.put(ApiClient());
    return Scaffold(
      appBar: AppBar(
        title: Text(postTitle),
      ),
      body: FutureBuilder(
        future: apiClient.getComments(1),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text('An error occured'),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final comment = snapshot.data![index];
              return ListTile(
                subtitle: Text(comment.body, style: Theme.of(context).textTheme.bodySmall,),
              );
            },
          );
        },
      ),
    );
  }
}
