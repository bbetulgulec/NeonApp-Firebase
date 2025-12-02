abstract class CrashlyticsRepository {
  Future<void> logNonFatalError(dynamic exception, StackTrace stack);
  Future<void> logMessage(String message);
  Future<void> crashAppForTesting();
  Future<void> crash();
}
