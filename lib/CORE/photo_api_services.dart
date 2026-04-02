import 'dart:convert';

import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_modle.dart';
import 'package:http/http.dart';

class PhotoApiServices {
  Future<List<PhotoModle>> fetchPhotoData() async {
    try {
      var response = await get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );
      if (response.statusCode == 200) {
        final List result = jsonDecode(response.body.toString());
        return result.map((e) => PhotoModle.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e, s) {
      print('the error is ____________ ${s} and $e');
      return [];
    }
  }
}
