
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/counter/counter_event.dart';
import 'package:flutter_bloc_demo/counter/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterInitialState(count: 0)) {
    on<CounterIncrementEvent>((event, emit) {
      emit(CounterIncrementState(incount: event.intCount + 1));
    });

    on<CounterDecrementEvent>((event, emit) {
      emit(CounterDecrementState(decount: event.decCount - 1));
    });
  }
}
