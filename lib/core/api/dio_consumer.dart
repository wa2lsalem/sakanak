import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:sakanak_app/core/api/api_consumer.dart';
import 'package:sakanak_app/core/api/api_interceptor.dart';
import 'package:sakanak_app/core/api/end_ponits.dart';
import 'package:sakanak_app/core/errors/error_model.dart';
import 'package:sakanak_app/core/errors/exceptions.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;
  DioConsumer({required this.dio}) {
    dio.options = BaseOptions(
      baseUrl: EndPoints.baseUrl,
      headers: {
        'Accept': 'application/vnd.api+json',
        'Content-Type': 'application/vnd.api+json',
      },
      followRedirects: false,
      validateStatus: (status) => status != null && status < 500,
    );
    dio.interceptors.add(ApiInterceptor());
    dio.interceptors.add(PrettyDioLogger());
  }

  @override
  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFromData = false,
  }) async {
    try {
      final response = await dio.delete(
        path,
        data: isFromData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters);
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw ServerException(
          errModel: ErrorModel(message: response.data['message']),
        );
      }
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFromData = false,
  }) async {
    try {
      final response = await dio.patch(
        path,
        data: isFromData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw ServerException(
          errModel: ErrorModel(message: response.data['message']),
        );
      }
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }

  @override
  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFromData = false,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: isFromData ? FormData.fromMap(data) : data,
      );

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw ServerException(
          errModel: ErrorModel(
            message: response.data['message'] ?? "حصل مشكله ",
          ),
        );
      }
    } on DioException catch (e) {
      handleDioExceptions(e);
    }
  }
}
