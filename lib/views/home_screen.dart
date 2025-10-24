import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasbeh/core/app_colors.dart';
import 'package:tasbeh/models/counter_cubit.dart';

class Tasbeh extends StatefulWidget {
  const Tasbeh({super.key});
  
  @override
  State<Tasbeh> createState() => _TasbehState();
}

class _TasbehState extends State<Tasbeh> {
  bool isDarkMode = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: isDarkMode
            ? AppColors.darkAppBar
            : AppColors.lightAppBar,

        title: Text(
          'أذكار',
          style: GoogleFonts.arefRuqaa(
            fontSize: 50,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
            },
            
            child: Container(
              height: 50,
              width: 40,
              decoration: BoxDecoration(
                color: isDarkMode
                    ? AppColors.darkModeButton
                    : AppColors.lightModeButton,
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: Colors.black, width: 1.5),
              ),
              child: Icon(
                isDarkMode ? Icons.light_mode : Icons.dark_mode,
                color: Colors.black87,
                size: 30,
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 30),
              child: Container(
                height: 200,
                width: 400,
                decoration: BoxDecoration(
                  color: isDarkMode 
                  ? AppColors.darkDhikrCard
                  : AppColors.lightDhikrCard,
                  borderRadius: BorderRadius.circular(20),
                  border: BoxBorder.all(
                    color: AppColors.dhikrCardBorder,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isDarkMode 
                      ? AppColors.darkDhikrShadow
                      : AppColors.lightDhikrShadow,
                      blurRadius: 1,
                      spreadRadius: 1,
                      offset: Offset(-1, -1)
                    ),
                  ]
                ),
                child: Center(
                  child: Text('اللم صل وسلم على نبينا محمد',
                  style: GoogleFonts.arefRuqaa(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            BlocBuilder<CounterCubit, int>(
              builder: (_, state){
                return Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: isDarkMode 
                    ? AppColors.darkCounterCard
                    : AppColors.lightCounterCard,
                    borderRadius: BorderRadius.circular(40),
                    border:  Border.all(
                      color: AppColors.counterBorder,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDarkMode
                        ? AppColors.darkCounterShadow
                        : AppColors.lightCounterShadow,
                        blurRadius: 1,
                        spreadRadius: 1,
                        offset: Offset(-1, -1),
                      )
                    ]
                  ),
                  child: Center(
                    child: Text('${state}',
                    style: TextStyle(
                      fontSize: 40,
                      color: Colors.white,
                    ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    color: isDarkMode
                    ? AppColors.darkIncrementButton
                    : AppColors.lightIncrementButton,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.incrementBorder,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDarkMode
                        ? AppColors.darkIncrementShadow
                        : AppColors.lightIncrementShadow,
                        blurRadius: 1,
                        spreadRadius: 1,
                        offset: Offset(-1, -1),
                      ),
                    ],
                  ),
                  child: TextButton(
                    onPressed: (){
                      context.read<CounterCubit>().increment();
                    }, 
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 30,
                    ),
                    ),
                ),
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    color: isDarkMode
                    ? AppColors.darkResetButton
                    : AppColors.lightResetButton,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.resetBorder,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDarkMode
                        ? AppColors.darkResetShadow
                        : AppColors.lightResetShadow,
                        blurRadius: 1,
                        spreadRadius: 1,
                        offset: Offset(-1, -1),
                      ),
                    ],
                  ),
                  child: TextButton(
                    onPressed: (){
                      context.read<CounterCubit>().reset();
                    }, 
                    child: Icon(
                      Icons.replay,
                      color: Colors.white,
                      size: 30,
                    )
                    ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}



