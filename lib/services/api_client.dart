import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/post_model.dart';

class ApiClient {

final _dio = Dio();

Future<List<Post>> getPosts(BuildContext context) async {
  try{
    final res = await _dio.get('http://jsonplaceholder.typicode.com/posts',);
    final posts = (res.data as List).map((e) => Post.fromJson(e),).toList();
    return posts;
  } catch(e) {
    print(e.toString());
    Get.snackbar('An error occured', 'Check your internet connection');
    throw Exception(e.toString());
  }
 
}

Future<Post> retrievePost(BuildContext context,) async {
  try{
    final res = await _dio.get('http://jsonplaceholder.typicode.com/posts/1',);
    final post = Post.fromJson(res.data);
    return post;
  } catch(e) {
    print(e.toString());
    Get.snackbar('An error occured', 'Check your internet connection');
    throw Exception(e.toString());
  }
}



}