import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import '../error/exceptions.dart';
import 'api_client.dart';

/// [ApiClient] backed by Dio. This is the only file in the app that uses Dio.
final class DioApiClient implements ApiClient {
  /// Takes a ready-made [Dio]. Use [DioApiClient.withDefaults] in the app.
  DioApiClient(this._dio);

  /// A client configured with the app's base URL and timeouts.
  factory DioApiClient.withDefaults() {
    return DioApiClient(
      Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: ApiConstants.connectTimeout,
          receiveTimeout: ApiConstants.receiveTimeout,
          responseType: ResponseType.json,
        ),
      ),
    );
  }

  final Dio _dio;

  @override
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final Response<Object?> response;
    try {
      response = await _dio.get<Object?>(
        path,
        queryParameters: queryParameters,
      );
    } on DioException catch (error) {
      throw _toAppException(error);
    }

    final data = response.data;
    if (data is Map<String, dynamic>) return data;
    throw const ParsingException();
  }

  @override
  void close() => _dio.close();

  AppException _toAppException(DioException error) {
    return switch (error.type) {
      DioExceptionType.badResponse => ServerException(
        statusCode: error.response?.statusCode,
      ),
      // Dio reports a body that isn't valid JSON as an unknown error
      // wrapping a FormatException.
      DioExceptionType.unknown when error.error is FormatException =>
        const ParsingException(),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout ||
      DioExceptionType.connectionError ||
      DioExceptionType.badCertificate ||
      DioExceptionType.cancel ||
      DioExceptionType.unknown => const NetworkException(),
    };
  }
}
