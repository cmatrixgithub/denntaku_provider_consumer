import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './model/dentaku_model.dart';
import './pages/my_home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => DentakuModel(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}
