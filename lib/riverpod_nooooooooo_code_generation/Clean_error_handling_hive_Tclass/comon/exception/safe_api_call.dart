
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/comon/exception/app_exception.dart';

extension SafeApiCall on AppErrorHandler {
  /// این متد هر درخواست async را می‌گیرد و در صورت بروز خطا، آن را خودکار تمیز می‌کند
  static Future<T> guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (e) {
      throw AppErrorHandler.handle(e);
    }
  }
}