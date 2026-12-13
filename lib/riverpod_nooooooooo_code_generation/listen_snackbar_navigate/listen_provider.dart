import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthState {
  final AuthStatus status;
  final String? errorMessage;

  const AuthState({this.status = AuthStatus.initial, this.errorMessage});
}

final authProvider =
    NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    final auth = const AuthState();
    return auth;
  }

  Future<void> login(String userName, String password) async {
    var a = 5;
    // ۱. ابتدا وضعیت را به حالت در حال بارگذاری می‌بریم
    state = const AuthState(status: AuthStatus.loading);

    // شبیه‌سازی درخواست اینترنتی با ۲ ثانیه تأخیر
    await Future.delayed(const Duration(seconds: 2));

    if (userName == 'admin' && password == '1234') {
       state = const AuthState(status: AuthStatus.success);
    } else {
      state = const AuthState(status: AuthStatus.failure , errorMessage: "نام کاربری یا رمز عبور اشتباه است!");
    }
  }
}
