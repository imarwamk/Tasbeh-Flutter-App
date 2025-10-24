import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasbeh/main.dart';



class CounterCubit  extends Cubit<int>{
  CounterCubit() : super(
      sharedPreferences.getInt('counter_key') ?? 0
  );
  void increment(){
    sharedPreferences.setInt('counter_key', state + 1);
    emit(state + 1);
    
  }
  void reset(){
    sharedPreferences.setInt('counter_key', 0);
    emit(0);
  }
}