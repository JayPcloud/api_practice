import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:theme_practice/services/api_client.dart';

class HomePageController extends GetxController{

  final apiClient = Get.put(ApiClient());
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  RxBool isLoading = false.obs;

  void createPost() async{
    try {
      if(formKey.currentState?.validate() ?? false) {
      isLoading.value = true;
      await apiClient.createPost(titleController.text.trim(), bodyController.text);
      isLoading.value = false;
      Get.back();
      Get.showSnackbar(
       GetSnackBar(
        message: 'Post created successfully',
        duration: Duration(seconds: 1),
       )

      );
    }
    } catch(e) {
      isLoading.value=false;
      Get.back();
      Get.showSnackbar(
       GetSnackBar(
        message: 'An error occured',
        duration: Duration(seconds: 1),
       )

      );
    }
    
  }


  String? fieldValidator(String? text) {
    if(text?.trim().isEmpty ?? true) {
      return 'This Field is required';
    }
  }


}