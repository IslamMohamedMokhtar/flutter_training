import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/blocs/counter/counter_event.dart';
import 'package:training_flutter/blocs/counter/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(0)) {
    // Handle increment event
    on<IncrementEvent>((event, emit) {
      emit(CounterState(state.count + 1));
    });

    // Handle decrement event
    on<DecrementEvent>((event, emit) {
      if(state.count > 0) emit(CounterState(state.count - 1));
    });
  }
}
