import 'package:api_new_project_mvvm/FEATURES/PHOTO/VIEW/photo_api_services.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_modle.dart';

class PhotoRepository {
  final PhotoApiServices apiServices;

  PhotoRepository(this.apiServices);

  // Get photos from service
  Future<List<PhotoModle>> fetchPhotos() async {
    try {
      final photoList = await apiServices.fetchPhotoData();
      return photoList;
    } catch (e) {
      // Optionally handle or log errors
      print('Error in repository: $e');
      return [];
    }
  }
}
