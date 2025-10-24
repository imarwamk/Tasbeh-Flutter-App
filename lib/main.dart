import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasbeh/models/counter_cubit.dart';
import 'package:tasbeh/views/home_screen.dart';


late SharedPreferences sharedPreferences;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  sharedPreferences = await SharedPreferences.getInstance();
  bool isDarkMode = false;

  runApp(
    BlocProvider(
      create: (create) => CounterCubit(),
      child: MaterialApp(
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        // ignore: dead_code
        themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
        debugShowCheckedModeBanner: false,
        home: Tasbeh(),
      ),
    ),
  );
}
