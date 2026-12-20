import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/login/bloc/login_bloc.dart';
import 'package:flutter_bloc_demo/login/bloc/login_event.dart';
import 'package:flutter_bloc_demo/login/bloc/login_state.dart';
import 'package:flutter_bloc_demo/login/model/loginreqmodel.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Page')),
      body: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          if (state is LoginInitialState) {
            return Padding(
              padding: EdgeInsetsGeometry.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: username,
                    decoration: InputDecoration(hint: Text('Username')),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller: password,
                    decoration: InputDecoration(hint: Text('Password')),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      BlocProvider.of<LoginBloc>(context).add(
                        LoginRequestEvent(
                          loginReqModel: LoginReqModel(
                            username: username.text,
                            password: password.text,
                          ),
                        ),
                      );
                    },
                    child: Text('Login'),
                  ),
                ],
              ),
            );
          } else if (state is LoginLoadingState) {
            return CircularProgressIndicator();
          } else if (state is LoginLoadedState) {
            return Center(child: Text(state.loginResModel?.email ?? 'NA',style: TextStyle(color: Colors.black),));
          } else if (state is LoginErrorState) {
            return Center(child: Text(state.errorMsg ?? '',style: TextStyle(color: Colors.black),));
          } else {
            return Container();
          }
        },
      ),
    );
  }
}
