import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app/providers/user.dart';
import 'package:app/screens/login.dart';
import 'package:app/screens/home.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      initialRoute: Login.id,
      routes: {
        Login.id: (context) => const Login(),
        HomeScreen.id: (context) => const HomeScreen(),
      },
    );
  }
}
