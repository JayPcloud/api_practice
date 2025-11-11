import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:theme_practice/models/comment_model.dart';
import '../models/post_model.dart';

class ApiClient extends GetxService{
  late Dio dio;

  final storage = GetStorage();
  @override
  void onInit() {
    dio = Dio(BaseOptions(baseUrl: 'https://reqres.in/api'));
    dio.interceptors.add(
     InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = storage.read("token");
        options.headers['Authorization']='Bearer $token';
        handler.next(options);
      },
     ) 
    );
    super.onInit();
  }

  final _dio = Dio();

  Future<List<Post>> getPosts(BuildContext context) async {
    try {
      final res = await _dio.get(
        'http://jsonplaceholder.typicode.com/posts',
      );
      final posts = (res.data as List)
          .map(
            (e) => Post.fromJson(e),
          )
          .toList();
      return posts;
    } catch (e) {
      print(e.toString());
      Get.snackbar('An error occured', 'Check your internet connection');
      throw Exception(e.toString());
    }
  }

  Future<Post> retrievePost(
    BuildContext context,
  ) async {
    try {
      final res = await _dio.get(
        'http://jsonplaceholder.typicode.com/posts/1',
      );
      final post = Post.fromJson(res.data);
      return post;
    } catch (e) {
      print(e.toString());
      Get.snackbar('An error occured', 'Check your internet connection');
      throw Exception(e.toString());
    }
  }

  Future<List<CommentModel>> getComments(int postid) async {
    try {
      final res = await _dio.get('http://jsonplaceholder.typicode.com/posts/$postid/comments');
      final comments = (res.data as List).map((e) => CommentModel.fromJson(e),).toList();
      return comments;
    } catch(e) {
      print(e.toString());
      Get.snackbar('An error occured', 'Something went wrong. Please try again later');
      throw Exception(e.toString());
    }
  }

  Future createPost(String title, String body) async {
    try {
      final resp = await _dio.post(
      'http://jsonplaceholder.typicode.com/posts',
      data: {
        'title' : title,
        'body': body,
      },
      );
    print(resp.statusCode);
    } catch (e) {
      print(e.toString());
      Get.snackbar('An error occured', "Couldn't create post");
      throw Exception(e.toString());
    }
  }

}
