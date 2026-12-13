import 'package:dio/dio.dart';

/// کلاس اختصاصی برای نمایش خطاهای تمیز و قابل فهم به کاربر
class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException({required this.message, this.statusCode});

  @override
  String toString() => message;
}

/// کلاس مرکزی برای مدیریت و تبدیل تمام خطاهای Dio و سیستم
class AppErrorHandler {
  AppErrorHandler._();

  static AppException handle(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is FormatException) {
      return const AppException(
          message: 'فرمت داده‌های دریافتی از سرور نامعتبر است.');
    } else if (error is AppException) {
      return error;
    } else {
      return AppException(
          message: 'خطای نامشخص رخ داده است: ${error.toString()}');
    }
  }

  static AppException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppException(
          message:
              'زمان اتصال به سرور به پایان رسید. لطفاً اتصال اینترنت را بررسی کنید.',
        );

      case DioExceptionType.connectionError:
        return const AppException(
          message: 'اتصال به اینترنت برقرار نیست یا سرور در دسترس نمی‌باشد.',
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        return AppException(
          statusCode: statusCode,
          message: _handleStatusCode(statusCode),
        );

      case DioExceptionType.cancel:
        return const AppException(message: 'درخواست لغو شد.');

      case DioExceptionType.badCertificate:
        return const AppException(message: 'گواهی امنیتی سرور نامعتبر است.');

      case DioExceptionType.unknown:
      default:
        return const AppException(
          message:
              'خطایی در ارتباط با سرور رخ داده است. لطفاً بعداً تلاش کنید.',
        );
    }
  }

  static String _handleStatusCode (int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'درخواست نامعتبر است (کد ۴۰۰).';
      case 401:
        return 'شما وارد حساب کاربری نشده‌اید یا نشست شما منقضی شده است (کد ۴۰۱).';
      case 403:
        return 'شما دسترسی مجاز به این بخش را ندارید (کد ۴۰۳).';
      case 404:
        return 'اطلاعات مورد نظر در سرور یافت نشد (کد ۴۰۴).';
      case 500:
        return 'خطای داخلی سرور رخ داده است (کد ۵۰۰).';
      case 502:
      case 503:
        return 'سرور موقتاً در دسترس نیست. لطفاً دقایقی دیگر امتحان کنید.';
      default:
        return 'خطای سرور با کد: $statusCode';
    }
  }
}
