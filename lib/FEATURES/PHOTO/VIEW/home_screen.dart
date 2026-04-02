import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_modle.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/viewModle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PhotoViewModle>().fetchPhoto();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Consumer<PhotoViewModle>(
          builder: (context, value, child) {
            if (value.loading) {
              return Center(child: CircularProgressIndicator());
            }
            if (value.photo.isEmpty) {
              return Center(child: Text('No data found'));
            }

            return ListView.builder(
              itemCount: value.photo.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(value.photo[index].id.toString()),
                  ),
                  title: Text(value.photo[index].title.toString()),
                  subtitle: Text(value.photo[index].body.toString()),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
