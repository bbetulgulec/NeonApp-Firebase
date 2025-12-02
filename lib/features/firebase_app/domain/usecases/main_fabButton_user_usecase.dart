import 'package:firebase_app/features/firebase_app/domain/repositories/firestore_repository.dart';

class MainFabbuttonUserUsecase {
  final FirestoreRepository _firestoreRepository;

  MainFabbuttonUserUsecase(this._firestoreRepository);

  Future<void> execute(String collection, Map<String, dynamic> data) {
    return _firestoreRepository.uploadData(collection, data);
  }

  Future<List<Map<String, dynamic>>> executefetchData(String collection) {
    return _firestoreRepository.fetchData(collection);
  }
}
