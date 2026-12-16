import 'package:flutter/material.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/pagination/presentation/screens/paginated_posts_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/CleanArc/features/posts/presentation/screens/post_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/presentation/screens/hive_profile_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/posts/presentation/post_clean_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/book_store/book_store_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/copy/search_copy_new_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/copy/search_copy_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/derived_provider/derived_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/language/change_language_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/listen_snackbar_navigate/listen_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/search/search_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/select/select_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/share_pref_secure_storage/presentation/screens/text_storage_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/tabbar/tabbar_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/timer/timer_screen.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/theme/change_theme_screen.dart';

import 'common/routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.red,
        body: Center(
          child: Expanded(
              child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5.0,
              children: [
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PostCleanScreen(),
                        ),
                      );
                    },
                    child: Text("Clean Arc error handling Tclass Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TimerScreen(),
                        ),
                      );
                    },
                    child: Text("timer example")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChangeThemeScreen(),
                        ),
                      );
                    },
                    child: Text("Change Theme Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChangeLanguageScreen(),
                        ),
                      );
                    },
                    child: Text("Change Language Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PostPureScreen(),
                        ),
                      );
                    },
                    child: Text("get post list no code generation Screen")),
                ElevatedButton(
                    onPressed: () {
                      final Map<String, dynamic> args = {
                        'name': 'علی رضایی',
                        'email': 'ali@example.com',
                        'age': 28,
                      };
                      Navigator.of(context)
                          .pushNamed(Routes.argumentScreen, arguments: args);
                    },
                    child: Text("Argument Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PaginatedPostsScreen(),
                        ),
                      );
                    },
                    child: Text("Paginated Posts Screen no code generation")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchScreen(),
                        ),
                      );
                    },
                    child: Text("Search Screen no code generation")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TabbarScreen(),
                        ),
                      );
                    },
                    child: Text("Tabbar Screen no code generation")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchCopyScreen(),
                        ),
                      );
                    },
                    child: Text("Search Copy Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchCopyNewScreen(),
                        ),
                      );
                    },
                    child: Text("Search Copy new Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BookStoreScreen(),
                        ),
                      );
                    },
                    child: Text("Book Store Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ListenScreen(),
                        ),
                      );
                    },
                    child: Text("Listen snake bar navigation Screen")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DerivedScreen(),
                        ),
                      );
                    },
                    child: Text("Derived Screen ")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SelectScreen(),
                        ),
                      );
                    },
                    child: Text("select Screen (show some part of provider)")),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HiveProfileScreen(),
                        ),
                      );
                    },
                    child: Text("Hive Profile Screen")),
      
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TextStorageScreen(),
                        ),
                      );
                    },
                    child: Text("SharePref secureStorage Screen")),
      
      
      
              ],
            ),
          )),
        ),
      ),
    );
  }
}
