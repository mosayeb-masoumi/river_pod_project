import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/core/database/app_database.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/presentation/providers/hive_profile_provider.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/language/language_provider.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/language/localization/app_localizations_setup.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/presentation/providers/shareSecureStorageProvider.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/theme/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'common/routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();
  final database = AppDatabase();
  await database.init();

  runApp(ProviderScope(overrides: [
    sharedPreferencesProvider.overrideWithValue(sharedPreferences),
    appDatabaseProvider.overrideWithValue(database),
  ], child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final currentLocal = ref.watch(languageProvider);
    return MaterialApp(
      // initialRoute: '/',
      // // ۲. ثبت مسیرها (Routes) که در کد خود تعریف کرده بودید
      routes: Routes.routes,

      debugShowCheckedModeBanner: false,
      locale: currentLocal,
      supportedLocales: AppLocalizationsSetup.supportedLocales,
      localizationsDelegates: AppLocalizationsSetup.localizationsDelegates,
      title: 'Flutter Demo',
      themeMode: themeMode,
      theme: ThemeData.light(),
      // تنظیمات تم روشن
      darkTheme: ThemeData.dark(), // تنظیمات تم تاریک
      // home:const HomeScreen(),
    );
  }
}
