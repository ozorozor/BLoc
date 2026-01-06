import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/calculator_bloc.dart';
import 'pages/calculator_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CalculatorBloc>(
      create: (_) => CalculatorBloc(),
      child: MaterialApp(
        title: 'Calculator BLoC',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: CalculatorPage(),
      ),
    );
  }
}
