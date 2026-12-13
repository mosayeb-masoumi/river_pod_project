import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeProvider = NotifierProvider<ThemeNotifier , ThemeMode>(ThemeNotifier.new);
class ThemeNotifier extends Notifier<ThemeMode>{
  @override
  build() {
    return ThemeMode.light;
  }

  void toggleTheme(){
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }

}