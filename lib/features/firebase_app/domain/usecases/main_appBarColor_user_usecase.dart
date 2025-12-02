import 'package:firebase_app/features/firebase_app/domain/repositories/remoteConfig_repository.dart';
import 'package:flutter/widgets.dart';

class MainAppbarcolorUserUsecase {
  final RemoteconfigRepository repository;

  MainAppbarcolorUserUsecase(this.repository);

  Future<void> execute() async {
    repository.chanceColor();
  }

  Future<Color> executeColor() async {
    return await repository.getThemeColor();
  }
}
