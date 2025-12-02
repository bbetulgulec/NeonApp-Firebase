import 'package:firebase_app/features/firebase_app/domain/repositories/firestore_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseFirestoreRepository implements FirestoreRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> uploadData(String collection, Map<String, dynamic> data) async {
    final userId = data['userId'];

    if (userId != null && collection == 'users') {
      await _firestore
          .collection(collection)
          .doc(userId)
          .set(data, SetOptions(merge: true));
    } else {
      await _firestore.collection(collection).add(data);
    }
  }

  @override
  Future<List<Map<String, dynamic>>> fetchData(String collection) async {
    final snapshot = await _firestore
        .collection(collection)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }
}
