import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:theme_practice/controller/home_page_controller.dart';
import 'package:theme_practice/screens/comment_page.dart';
import 'package:theme_practice/services/api_client.dart';
import 'package:theme_practice/theme/theme_controller.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  
  final themeController = Get.put(ThemeController());
  final homeController = Get.put(HomePageController()); 

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        title: Text(
          widget.title,
        ),
        actions: [
          Switch(
              value: Get.isDarkMode,
              onChanged: (value) {
                themeController.changeTheme();
              })
        ],
      ),
      floatingActionButton:
          FloatingActionButton(
            child: Icon(Icons.add), 
            onPressed: () {
              showDialog(
                context: context, 
                builder: (context) => Dialog(
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Form(
                      key: homeController.formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Create a Post', style: Theme.of(context).textTheme.titleLarge,),
                          SizedBox(height: 25,),
                          TextFormField(
                            controller: homeController.titleController,
                            validator: (value) => homeController.fieldValidator(value),
                            decoration: InputDecoration(
                              label: Text('Title'),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)
                              )
                            ),
                          ),
                          SizedBox(height: 15,),
                          TextFormField(
                            controller: homeController.bodyController,
                            validator: (value) => homeController.fieldValidator(value),
                            maxLines: 3,
                                decoration: InputDecoration(
                                  label: Text('Content'),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10)
                                  )
                                ),
                              ),
                          SizedBox(height: 20,),
                          Center(
                            child: Obx(
                              ()=> MaterialButton(
                                elevation: 0,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                minWidth: double.infinity,
                                color: Theme.of(context).colorScheme.primary,
                                disabledColor:  Theme.of(context).colorScheme.primary.withOpacity(0.5),
                                onPressed: homeController.isLoading.value?null:homeController.createPost,
                                child: homeController.isLoading.value?SizedBox(height:20, width:20,child: CircularProgressIndicator(strokeWidth: 2,)):Text('Create Post', style: Theme.of(context).textTheme.bodyLarge,)
                                ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                );
            },
            
            ),
      body: FutureBuilder(
        future: ApiClient().getPosts(context),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text('An Error occured'),
            );
          } else {
            final posts = snapshot.data!;
            return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return ListTile(
                  onTap: () => Get.to(CommentPage(
                    postId: post.id,
                    postTitle: post.title,
                  )),
                  title: Text(
                    post.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  subtitle: Text(post.body,
                      style: Theme.of(context).textTheme.bodySmall),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
