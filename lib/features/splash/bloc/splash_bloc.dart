import 'package:expense/features/splash/bloc/splash_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class SplashBloc extends Bloc<splashEvent,SplashState>{
  SplashBloc(): super(SplashInitial()){
    on<CheckLoginEvent>(_checkLogin);
  }
  Future<void> _checkLogin(
      CheckLoginEvent event,
      Emitter<SplashState>emit,
      )async{
    emit (SplashLoading());
    await
  }
}