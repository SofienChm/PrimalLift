import 'package:primallift/features/profile/domain/profile_photo_store.dart';

/// In-memory photo store: records saved and deleted names.
class FakeProfilePhotoStore implements ProfilePhotoStore {
  final List<String> saved = [];
  final List<String> deleted = [];

  @override
  Future<String> save(String uid, String sourcePath) async {
    final name = '${uid}_${saved.length + 1}.jpg';
    saved.add(name);
    return name;
  }

  @override
  Future<String> pathOf(String fileName) async => '/photos/$fileName';

  @override
  Future<void> delete(String fileName) async => deleted.add(fileName);

  int deleteAllCalls = 0;

  @override
  Future<void> deleteAll() async => deleteAllCalls++;
}
