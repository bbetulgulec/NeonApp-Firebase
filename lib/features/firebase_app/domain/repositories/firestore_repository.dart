abstract class FirestoreRepository {
  Future<void> uploadData(String collection, Map<String, dynamic> data);
  Future<List<Map<String, dynamic>>> fetchData(String collection);
}
