import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final languageProvider = NotifierProvider<LanguageNotifier, Locale>(
  LanguageNotifier.new,
);

class LanguageNotifier extends Notifier<Locale> {
  @override
  Locale build() {
    return const Locale('fa');
  }

  void toggleLanguage() {
    state = state.languageCode == 'fa'
        ? const Locale('en')
        : const Locale('fa');
  }

  void setLanguage(String code) {
    if (code != 'fa' && code != 'en') {
      throw ArgumentError.value(
        code,
        'code',
        'Only fa and en are supported',
      );
    }

    state = Locale(code);
  }
}
