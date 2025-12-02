import 'package:firebase_app/features/firebase_app/domain/repositories/crashlytics_repository.dart';

class MainCrashlyticsUserUsecase {
  final CrashlyticsRepository _repository;

  MainCrashlyticsUserUsecase(this._repository);

  Future<void> logNonFatalError(dynamic exception, StackTrace stack) async {
    await _repository.logNonFatalError(exception, stack);
  }

  Future<void> logMessage(String message) async {
    await _repository.logMessage(message);
  }

  void crashAppForTesting() {
    _repository.crashAppForTesting();
  }

  Future<void> execute() async {
    _repository.crash();
  }

  CrashlyticsRepository get repository => _repository;
}
