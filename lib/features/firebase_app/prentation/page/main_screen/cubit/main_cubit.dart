import 'dart:io';
import 'dart:ui';

import 'package:firebase_app/features/firebase_app/domain/usecases/main_appBarColor_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/main_crashlytics_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/main_fabButton_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/main_fcm_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/signOut_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/cubit/main_state.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class MainCubit extends Cubit<MainState> {
  final SignoutUserUsecase _signoutUserUsecase;
  final MainFabbuttonUserUsecase _mainFabbuttonUserUsecase;
  final MainAppbarcolorUserUsecase _mainAppbarcolorUserUsecase;
  final MainCrashlyticsUserUsecase _crashlyticsUsecase;
  final MainFcmUserUsecase _fcmUserUsecase;
  final ImagePicker _picker = ImagePicker();
  String? _tempName;
  String? _tempDes;

  MainCubit(
    this._signoutUserUsecase,
    this._mainFabbuttonUserUsecase,
    this._mainAppbarcolorUserUsecase,
    this._crashlyticsUsecase,
    this._fcmUserUsecase,
  ) : super(MainInitial());

  Future<void> requestGalleryPermission() async {
    final status = await Permission.photos.request();

    if (status.isGranted) {
      emit(GalleryPermissionGranted());
    } else if (status.isDenied) {
      emit(GalleryPermissionDenied("Kullanıcı izin vermedi"));
    } else if (status.isPermanentlyDenied) {
      emit(GalleryPermissionPermanentlyDenied("İzin kalıcı olarak reddedildi"));
    }
  }

  Future<void> signOut() async {
    emit(MainLoading());
    try {
      await _signoutUserUsecase.execute();
      emit(MainSuccess());
    } on Exception catch (e) {
      emit(MainError(e.toString()));
    }
  }

  Future<void> pickPhotoFromGallery(String userId) async {
    if (_tempName == null || _tempDes == null) {
      emit(MainError("Yükleme bilgileri (isim/açıklama) eksik."));
      return;
    }

    final name = _tempName!;
    final des = _tempDes!;

    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

      if (image == null) {
        emit(MainError("Fotoğraf seçilmedi"));
        // Seçim yapılmazsa dahi geçici veriyi temizle
        _tempName = null;
        _tempDes = null;
        return;
      }

      emit(MainPhotoSelected(image.path));

      final file = File(image.path);
      final fileName = DateTime.now().millisecondsSinceEpoch.toString();

      final ref = FirebaseStorage.instance.ref().child(
        'users_photos/$userId/$fileName',
      );
      await ref.putFile(file);
      final downloadUrl = await ref.getDownloadURL();

      // Firestore'a name ve des değişkenlerini kullanarak kaydet
      await _mainFabbuttonUserUsecase.execute('photos', {
        'userId': userId,
        'photoUrl': downloadUrl,
        'name': name, // Geçici değişkenden gelen name
        'des': des, // Geçici değişkenden gelen des
        'createdAt': DateTime.now(),
      });

      // Başarılı kayıt sonrası geçici veriyi sıfırla
      _tempName = null;
      _tempDes = null;

      emit(MainPhotoUploadSuccess(downloadUrl));
    } catch (e) {
      // Hata durumunda da sıfırla
      _tempName = null;
      _tempDes = null;
      emit(MainError(e.toString()));
    }
  }

  Future<void> fetcheUserImages(String userId) async {
    emit(MainImageCardLoading());
    try {
      final data = await _mainFabbuttonUserUsecase.executefetchData('photos');

      final userImages = data
          .where((item) => item['userId'] == userId)
          .toList();

      // Düzeltildi: Veriyi List<Map<String, dynamic>> olarak emit et
      emit(MainImageCardSuccess(userImages));
    } catch (e) {
      emit(MainImageCardError(e.toString()));
    }
  }

  void setPendingUploadData({required String name, required String des}) {
    _tempName = name;
    _tempDes = des;
  }

  Future<void> loadAppbarColor() async {
    await _mainAppbarcolorUserUsecase.execute();

    final Color appbarColor = await _mainAppbarcolorUserUsecase.executeColor();

    emit(MainAppbarColorLoaded(appbarColor));
  }

  void toggleDeleteMode() {
    if (state is MainImageCardSuccess) {
      final currentState = state as MainImageCardSuccess;

      emit(currentState.copyWith(isDeleteMode: !currentState.isDeleteMode));
    }
  }

  void triggerFatalCrash() async {
    await _crashlyticsUsecase.execute();
  }

  Future<void> registerFCM(String userID) async {
    try {
      await _fcmUserUsecase.call(userID);
      emit(MainFCMSuccess());
    } catch (e, s) {
      print("registerFCM HATA: $e");
      print(s);
      emit(MainFCMError(e.toString()));
    }
  }
}
