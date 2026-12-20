import 'package:equatable/equatable.dart';

abstract class CounterState extends Equatable {}

class CounterInitialState extends CounterState{
  int? count;
  CounterInitialState ({
    required this.count
  });

  @override
  List<Object?> get props =>[count];
}


class CounterIncrementState extends CounterState{
  int? incount;
  CounterIncrementState ({
    required this.incount
  });

  @override
  List<Object?> get props =>[incount];
}

class CounterDecrementState extends CounterState{
  int? decount;
  CounterDecrementState ({
    required this.decount
  });

  @override
  List<Object?> get props =>[decount];
}