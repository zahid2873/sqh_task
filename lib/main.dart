import 'package:age_calculator/presentation/home/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
        title: '',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
         // colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),
          //scaffoldBackgroundColor: AppColors.bg,
          useMaterial3: true,
        ),
        home:  HomeTab(),
    );
  }
}
