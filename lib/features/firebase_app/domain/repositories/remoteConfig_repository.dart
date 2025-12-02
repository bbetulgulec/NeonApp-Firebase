import 'package:flutter/widgets.dart';

abstract class RemoteconfigRepository {
  Future<void> chanceColor();
  Future<Color> getThemeColor();
}
