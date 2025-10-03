import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_exam/states/login_sate.dart';


class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  void login(String email, String password) async {
    emit(LoginLoading());

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (email == "chakri@easycloud.in" && password == "welcome@123") {
      emit(LoginSucess());
    } else {
      emit(LoginFailure("Invalid email or password"));
    }
  }
}

