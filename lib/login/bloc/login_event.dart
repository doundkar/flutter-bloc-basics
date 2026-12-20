import 'package:equatable/equatable.dart';
import 'package:flutter_bloc_demo/login/model/loginreqmodel.dart';

abstract class LoginEvent extends Equatable {}

class LoginRequestEvent extends LoginEvent {
  LoginReqModel? loginReqModel;
  LoginRequestEvent({required this.loginReqModel});

  @override
  List<Object?> get props => [loginReqModel];
}

 







// what is abstract why create here this
// name constructor
// why extends with base class
// what is null safety
// what is equatable
// what is props