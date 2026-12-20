import 'package:equatable/equatable.dart';

abstract class CounterEvent extends Equatable {}

class CounterIncrementEvent extends CounterEvent {
  int intCount;
  CounterIncrementEvent({required this.intCount});
  @override
  List<Object?> get props => [intCount];
}

class CounterDecrementEvent extends CounterEvent {
  int decCount;
  CounterDecrementEvent({required this.decCount});
  @override
  List<Object?> get props => [decCount ];
}
