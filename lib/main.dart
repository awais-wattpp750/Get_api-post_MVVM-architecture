import 'package:api_new_project_mvvm/FEATURES/PHOTO/VIEW/photo_api_services.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/VIEW/home_screen.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_repository.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/viewModle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<PhotoViewModle>(
          create: (context) =>
              PhotoViewModle(PhotoRepository(PhotoApiServices())),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: MyHomePage(title: 'THIS IS MY HOME PAGE'),
      ),
    );
  }
}
