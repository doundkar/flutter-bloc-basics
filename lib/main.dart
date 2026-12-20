import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/counter/counter_bloc.dart';
import 'package:flutter_bloc_demo/counter/counter_page/counter_page.dart';
import 'package:flutter_bloc_demo/login/bloc/login_bloc.dart';
import 'package:flutter_bloc_demo/login/login_page.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return 
    // BlocProvider(
    //   create: (context) => CounterBloc(),
    //   child: 
    //   MaterialApp(
    //     debugShowCheckedModeBanner: false,
    //     home: CounterPage(),
    //   ),
    // );
    BlocProvider(create: (context) => LoginBloc(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),),);
  }

}