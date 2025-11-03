import 'package:flutter/material.dart';
import 'package:statemanagement/controllers/countcontroller.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement/controllers/logincontroller.dart';
import 'package:statemanagement/controllers/productcontroller.dart';
import 'package:statemanagement/views/loginpage.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<Countcontroller>(
          create: (_) => Countcontroller(),
        ),
        ChangeNotifierProvider<Logincontroller>(
          create: (_) => Logincontroller(),
        ),
        ChangeNotifierProvider(create: (_) => ProductController()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginPage(), debugShowCheckedModeBanner: false);
  }
}
