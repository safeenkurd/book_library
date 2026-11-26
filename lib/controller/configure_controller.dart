import 'package:dio/dio.dart';

/// NOTE:
/// We do **not** use Dio for the live catalog yet — book data is loaded from
/// local assets (`assets/data/books.json`) via [BookController.loadCatalog].
///
/// This file is kept ready for when you want to test / switch to a real API.
/// Update [url], set [userToken] after login, then call Dio methods from
/// controllers (e.g. `BookController.getBooks`) instead of the local loader.

class ConfigureController {
  static String url = 'https://api.example.com/api/v1/';
  static String imageBaseUrl = 'https://api.example.com/static/';
  static String acceptLanguage = 'en';
  static String userToken = '';

  static BaseOptions options = BaseOptions(
    baseUrl: url,
    responseType: ResponseType.json,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 50),
    sendTimeout: const Duration(seconds: 50),
    headers: {
      'Accept': 'application/json',
      'User-Agent': 'Library/1.0 (Flutter; mobile)',
    },
  );

  Dio dio = Dio(options);

  ConfigureController() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Accept-Language'] = acceptLanguage;
          if (userToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $userToken';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          return handler.next(error);
        },
      ),
    );
  }
}
