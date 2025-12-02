import 'package:firebase_app/features/firebase_app/domain/usecases/login_mail_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/login_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/resetPassword_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/login_screen/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUserUsecase _loginUsecase;
  final ResetPasswordUserUsecase _resetPasswordUsecase;
  final LoginMailUserUsecase _loginMailUserUsecase;

  LoginCubit(
    this._loginUsecase,
    this._resetPasswordUsecase,
    this._loginMailUserUsecase,
  ) : super(LoginInitial());

  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      await _loginUsecase.execute(email, password);

      emit(LoginSuccess());
    } on Exception catch (e) {
      emit(LoginError(e.toString()));
    }
  }

  Future<void> resetPassword(String email) async {
    emit(LoginLoading());
    try {
      await _resetPasswordUsecase.execute(email);

      emit(LoginSuccess());
    } on Exception catch (e) {
      emit(LoginError(e.toString()));
    }
  }

  Future<void> loginWithMail(String email) async {
    emit(LoginEmailLoading());
    try {
      await _loginMailUserUsecase.execute(email);

      emit(LoginEmailSuccess());
    } on Exception catch (e) {
      emit(LoginEmailError(e.toString()));
    }
  }
}
