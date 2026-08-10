import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';
class CounterBloc extends Bloc<CounterEvent,CounterState>{
  CounterBloc():super(CounterInitial()){
    on<Increment>((event,emit)
        {
           if(state.counter<10){
          emit(CounterUpdate(state.counter-1));
        }
  });
    on<Decrement>((event,emit) {
      if (state.counter > 0) {
        emit(CounterUpdate(state.counter - 1));
      }
    });
   on<Reset>((event,emit){
     emit(CounterReset());
  });
}
}
