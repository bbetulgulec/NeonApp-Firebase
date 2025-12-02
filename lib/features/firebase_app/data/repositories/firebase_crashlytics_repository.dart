import 'package:firebase_app/features/firebase_app/domain/repositories/crashlytics_repository.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class FirebaseCrashlyticsRepository extends CrashlyticsRepository {
  final FirebaseCrashlytics _crashlytics;

  FirebaseCrashlyticsRepository(this._crashlytics);

  @override
  Future<void> crashAppForTesting() async {
    _crashlytics.crash();
  }

  @override
  Future<void> crash() async {
    try {
      // Test için bir Dart Exception'ı fırlatıyoruz.
      throw Exception('Fatal Test Exception!');
    } catch (e, stack) {
      await FirebaseCrashlytics.instance.recordError(e, stack, fatal: true);
    }
  }

  @override
  Future<void> logMessage(String message) async {
    await _crashlytics.log(message);
  }

  @override
  Future<void> logNonFatalError(dynamic exception, StackTrace stack) async {
    await _crashlytics.recordError(exception, stack, fatal: true);
  }
}
