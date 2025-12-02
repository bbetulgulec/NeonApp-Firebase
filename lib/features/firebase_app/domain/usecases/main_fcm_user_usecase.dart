import 'package:firebase_app/features/firebase_app/domain/repositories/fcm_repository.dart';

class MainFcmUserUsecase {
  final FcmRepository fcmRepository;

  MainFcmUserUsecase(this.fcmRepository);

  Future<void> call(String userID) {
    return fcmRepository.saveToken(userID);
  }
}
