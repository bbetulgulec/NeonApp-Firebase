import 'dart:ui';

abstract class MainState {}

class MainInitial extends MainState {}

class MainLoading extends MainState {}

class MainSuccess extends MainState {}

class MainError extends MainState {
  final String message;
  MainError(this.message);
}

class MainPhotoSelected extends MainState {
  final String path;
  MainPhotoSelected(this.path);
}

class MainPhotoSelectionError extends MainState {
  final String message;
  MainPhotoSelectionError(this.message);
}

class GalleryPermissionGranted extends MainState {}

class GalleryPermissionDenied extends MainState {
  final String message;
  GalleryPermissionDenied(this.message);
}

class GalleryPermissionPermanentlyDenied extends MainState {
  final String message;
  GalleryPermissionPermanentlyDenied(this.message);
}

class MainPhotoUploading extends MainState {}

class MainPhotoUploadSuccess extends MainState {
  final String downloadUrl;
  MainPhotoUploadSuccess(this.downloadUrl);
}

class MainPhotoUploadError extends MainState {
  final String message;
  MainPhotoUploadError(this.message);
}

class MainImageCardLoading extends MainState {}

class MainAppbarColorChanged extends MainState {
  final String colorHex;
  MainAppbarColorChanged(this.colorHex);
}

class MainAppbarColorLoaded extends MainState {
  final Color color;
  MainAppbarColorLoaded(this.color);
}

class MainImageCardSuccess extends MainState {
  final List<Map<String, dynamic>> imageUrls;

  final bool isDeleteMode;

  // Constructor güncellendi
  MainImageCardSuccess(this.imageUrls, {this.isDeleteMode = false});

  // EKLENEN METOT: Sadece bu sınıfta tanımlı
  MainImageCardSuccess copyWith({
    bool? isDeleteMode,
    List<Map<String, dynamic>>? imageUrls,
  }) {
    return MainImageCardSuccess(
      imageUrls ?? this.imageUrls,
      isDeleteMode: isDeleteMode ?? this.isDeleteMode,
    );
  }
}

class MainImageCardError extends MainState {
  final String message;
  MainImageCardError(this.message);
}

class MainFCMInital extends MainState {}

class MainFCMLoadng extends MainState {}

class MainFCMSuccess extends MainState {}

class MainFCMError extends MainState {
  final String message;
  MainFCMError(this.message);
}
