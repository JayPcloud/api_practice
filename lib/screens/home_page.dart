import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeController = Get.put(ThemeController());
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

                  title: Text(
                    post.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  subtitle: Text(
                    post.body,
                    style: Theme.of(context).textTheme.titleLarge
                  ),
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
