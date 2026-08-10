abstract class CounterState {
  final int counter;
  CounterState(this.counter);
}
class CounterInitial extends CounterState{
  CounterInitial(): super(0);
}
class CounterUpdate extends CounterState{
  CounterUpdate(int counter): super(counter);
}
class CounterReset extends CounterState{
  CounterReset(): super(0);
}