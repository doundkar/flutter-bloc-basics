import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/login/bloc/login_event.dart';
import 'package:flutter_bloc_demo/login/bloc/login_state.dart';
import 'package:flutter_bloc_demo/login/model/loginresmodel.dart';
import 'package:flutter_bloc_demo/login/repo/login_repo.dart';

// Write Main logic and data get from repository

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState()) {
    on<LoginRequestEvent>((event, emit) async {
      emit(LoginLoadingState());
      try {
        LoginResModel loginResModel = await LoginRepo().login(
          event.loginReqModel?.username ?? '',
          event.loginReqModel?.password ?? '',
        );
        emit(LoginLoadedState(loginResModel: loginResModel));
      } catch (e) {
        emit(LoginErrorState(errorMsg: e.toString()));
      }
    });
  }
}
