import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/language/localization/app_localizations_delegate.dart';


class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;
  Map<String, String> _localizedStrings = {};

  static AppLocalizations of(BuildContext context) {
    final localizations =
    Localizations.of<AppLocalizations>(context, AppLocalizations);

    assert(
    localizations != null,
    'AppLocalizations was not found in the widget tree.',
    );

    return localizations!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
  AppLocalizationsDelegate();

  Future<void> load() async {
    final languageCode = locale.languageCode == 'en' ? 'en' : 'fa';
    final jsonString =
    await rootBundle.loadString('assets/lang/$languageCode.json');
    final Map<String, dynamic> jsonMap =
    json.decode(jsonString) as Map<String, dynamic>;

    _localizedStrings = jsonMap.map(
          (key, value) => MapEntry(key, value.toString()),
    );
  }

  String translate(String key) {
    final normalizedKey = key.trim();
    return _localizedStrings[normalizedKey] ?? normalizedKey;
  }

  bool get isEnLocale => locale.languageCode == 'en';
}