import 'package:dio/dio.dart';
import 'package:sakanak_app/core/errors/error_model.dart';

class ServerException implements Exception {
  final ErrorModel errModel;

  ServerException({required this.errModel});
}

void handleDioExceptions(DioException e) {
  ErrorModel errorModel;

  // أولاً: لو السيرفر مرجعش response أو الـ data مش Map
  if (e.response?.data is! Map<String, dynamic>) {
    errorModel = ErrorModel(
      message: 'حدث خطأ في الاتصال بالسيرفر أو الرد غير مفهوم',
    );
    throw ServerException(errModel: errorModel);
  }

  // لو فيه response واضح من السيرفر
  final data = e.response!.data as Map<String, dynamic>;

  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      errorModel = ErrorModel(message: 'انتهت مهلة الاتصال بالسيرفر');
      break;
    case DioExceptionType.sendTimeout:
      errorModel = ErrorModel(message: 'انتهت مهلة إرسال البيانات');
      break;
    case DioExceptionType.receiveTimeout:
      errorModel = ErrorModel(message: 'السيرفر لم يرد في الوقت المحدد');
      break;
    case DioExceptionType.cancel:
      errorModel = ErrorModel(message: 'تم إلغاء العملية');
      break;
    case DioExceptionType.connectionError:
      errorModel = ErrorModel(message: 'تحقق من اتصال الإنترنت');
      break;

    case DioExceptionType.badResponse:
      switch (e.response?.statusCode) {
        case 400:
          errorModel = ErrorModel.fromJson(data);
          break;
        case 401:
          errorModel = ErrorModel.fromJson(data);
          break;
        case 403:
          errorModel = ErrorModel.fromJson(data);
          break;
        case 404:
          errorModel = ErrorModel(message: 'العنوان غير موجود');
          break;
        case 409:
          errorModel = ErrorModel.fromJson(data);
          break;
        case 422:
          errorModel = ErrorModel.fromJson(data);
          break;
        case 500:
        case 504:
          errorModel = ErrorModel(message: 'حدث خطأ في السيرفر');
          break;
        default:
          errorModel = ErrorModel(
            message: 'حدث خطأ غير متوقع (${e.response?.statusCode})',
          );
      }
      break;

    case DioExceptionType.badCertificate:
      errorModel = ErrorModel(message: 'شهادة الأمان غير صالحة');
      break;

    case DioExceptionType.unknown:
      errorModel = ErrorModel(message: 'خطأ غير معروف أثناء الاتصال');
      break;
  }

  throw ServerException(errModel: errorModel);
}
