import 'package:flutter/material.dart';
import 'package:flutter_assignment/presentation/home/home_screen.dart';
import 'package:flutter_assignment/presentation/login/login_screen.dart';

class AppRoutes {
  static const String initialRoute = '/';
  static const String homeScreen = '/home_screen';

  static Map<String, WidgetBuilder> get routes => {
    initialRoute: (context) => const LoginScreen(),
    homeScreen: (context) => const HomeScreen(),
  };
}
