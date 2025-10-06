import 'package:dio/dio.dart';

class ErrorHandler {
  static String getErrorMessage(dynamic error) {
    if (error is DioException) {
      final response = error.response;

      if (response != null) {
        final data = response.data;

        // 🟡 Handle Laravel validation errors (422)
        if (response.statusCode == 422 && data is Map<String, dynamic>) {
          if (data['errors'] != null && data['errors'] is Map) {
            final errors = data['errors'] as Map;
            final firstError = errors.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              return firstError.first.toString();
            }
          }
          if (data['message'] != null) {
            return data['message'].toString();
          }
        }

        // 🔴 General Laravel error message
        if (data is Map && data['message'] != null) {
          return data['message'].toString();
        }

        // 🔵 Response is plain string
        if (data is String) return data;

        // 🔘 Unknown structured error
        return "خطأ غير متوقع من الخادم (${response.statusCode})";
      }

      // 🌐 Connection errors
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return "انتهت مهلة الاتصال بالخادم، تحقق من الإنترنت";
        case DioExceptionType.receiveTimeout:
          return "الخادم لم يستجب في الوقت المحدد";
        case DioExceptionType.connectionError:
          return "فشل الاتصال بالخادم، تحقق من الشبكة";
        default:
          return "حدث خطأ أثناء الاتصال بالخادم";
      }
    }

    if (error is FormatException) {
      return "خطأ في تنسيق البيانات";
    }

    // 🧩 Fallback
    return "حدث خطأ غير معروف، يرجى المحاولة لاحقاً";
  }
}
