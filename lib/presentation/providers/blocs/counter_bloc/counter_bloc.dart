import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState()) {
    on<CounterIncremented>(_onIncrementCounter);
    on<CounterReset>(_onResetCounter);
  }

  void _onIncrementCounter(CounterIncremented event, Emitter<CounterState> emit) {
    emit(state.copyWith(counter: state.counter + event.value, transactionCount: state.transactionCount + 1));
  }

  void _onResetCounter(CounterReset event, Emitter<CounterState> emit) {
    emit(state.copyWith(counter: 0));
  }

  void incrementBy([int value = 1]) {
    add(CounterIncremented(value));
  }

  void resetCounter() {
    add(CounterReset());
  }
}
