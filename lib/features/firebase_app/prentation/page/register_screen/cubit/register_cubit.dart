import 'package:firebase_app/features/firebase_app/domain/usecases/create_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/register_screen/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final CreateUserUsecase _createUserUsecase;

  RegisterCubit(this._createUserUsecase) : super(RegisterInitial());

  Future<void> register(String email, String password) async {
    emit(RegisterLoading());
    try {
      await _createUserUsecase.execute(email, password);

      emit(RegisterEmailSent());
      emit(RegisterSuccess());
    } on Exception catch (e) {
      emit(RegisterError(e.toString()));
    }
  }
}
