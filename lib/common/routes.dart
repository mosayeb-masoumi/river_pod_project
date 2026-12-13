import 'package:flutter/material.dart';
import 'package:riverpod_example/home_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/arguments/ArgumentScreen.dart';

class Routes {
  Routes._();

  static const String homeScreen = '/';
  static const String argumentScreen = '/argument_screen';
  //...//

  static final routes = <String, WidgetBuilder>{
    homeScreen: (BuildContext context) => const HomeScreen(),
    argumentScreen: (BuildContext context) => const ArgumentScreen(),
    // ... //
  };
}
