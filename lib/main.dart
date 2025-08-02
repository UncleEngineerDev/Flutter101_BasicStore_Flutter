import 'package:flutter/material.dart';
import 'package:flutter_101_basic_store/bloc/product_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter 101: Basic Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
      ),
      home: BlocProvider(
        create: (context) => ProductBloc(),
        child: const HomeScreen(),
      ),
    );
  }
}
