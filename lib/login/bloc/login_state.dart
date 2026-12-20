import 'package:equatable/equatable.dart';
import 'package:flutter_bloc_demo/login/model/loginresmodel.dart';

abstract class LoginState extends Equatable {}

class LoginInitialState extends LoginState{
  @override
  List<Object?> get props =>[];
}

class LoginLoadingState extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginLoadedState extends LoginState {
  LoginResModel? loginResModel;
  LoginLoadedState({required this.loginResModel});

  @override
  List<Object?> get props => [loginResModel];
}

class LoginErrorState extends LoginState {
  String? errorMsg;
  LoginErrorState({required this.errorMsg});

  @override
  List<Object?> get props => [errorMsg];
}
