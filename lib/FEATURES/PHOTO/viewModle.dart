import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_modle.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_repository.dart';
import 'package:flutter/material.dart';

class PhotoViewModle extends ChangeNotifier {
  final PhotoRepository repository;
  PhotoViewModle(this.repository);
  List<PhotoModle> _photo = [];
  bool _isloading = false;
  String _error = '';

  List<PhotoModle> get photo => _photo;
  bool get loading => _isloading;
  String get error => _error;
  Future<void> fetchPhoto() async {
    _isloading = true;
    notifyListeners();
    try {
      _photo = await repository.fetchPhotos();
      _error = '';
    } catch (e) {
      _error = 'failed to load the images';
      _photo = [];
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }
}
