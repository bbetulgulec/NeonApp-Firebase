import 'dart:ui';

import 'package:firebase_app/features/firebase_app/domain/repositories/remoteConfig_repository.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';

class FirebaseRemoteconfigRepository extends RemoteconfigRepository {
  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;
  static const int DEFAULT_COLOR = 0xFF024379;

  @override
  Future<void> chanceColor() async {
    await _remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: Duration(seconds: 2),
        minimumFetchInterval: Duration.zero,
      ),
    );

    await _remoteConfig.fetchAndActivate();
  }

  @override
  Future<Color> getThemeColor() async {
    final hexString = _remoteConfig.getString("appbar_color");

    try {
      final int colorValue = int.parse(hexString);
      return Color(colorValue);
    } catch (e) {
      debugPrint("Remote Config Renk Hatası: $e - Gelen Hex: $hexString");
      return Color(DEFAULT_COLOR);
    }
  }
}
