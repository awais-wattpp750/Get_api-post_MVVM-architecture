import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_modle.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/photo_repository.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/viewModle.dart';
import 'package:api_new_project_mvvm/FEATURES/PHOTO/VIEW/photo_api_services.dart';
import 'package:flutter_test/flutter_test.dart';

class MockitoApiServices extends PhotoApiServices {
  @override
  Future<List<PhotoModle>> fetchPhotoData() async {
    return [
      PhotoModle(
        userId: 1,
        id: 2,
        title: 'this is my title',
        body: 'this is my post for user',
      ),
      PhotoModle(
        userId: 22,
        id: 12,
        title: 'this is my title',
        body: 'this is my post for user',
      ),
    ];
  }
}

void main() {
  test('Fetch posts successfully', () async {
    final apiServices = MockitoApiServices();
    final repository = PhotoRepository(apiServices);
    final viewModel = PhotoViewModle(repository);

    await viewModel.fetchPhoto();

    expect(viewModel.loading, false);
    expect(viewModel.photo.isNotEmpty, true);
    expect(viewModel.photo.length, 2);
    print('test completed here -------');
  });
}
