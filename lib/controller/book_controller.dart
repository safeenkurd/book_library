import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import 'configure_controller.dart';

/// Catalog is local for now. Dio helpers below are for API testing later.
class BookController {
  Dio dio = ConfigureController().dio;

  /// Active path: load books from local JSON (no network).
  Future<Map<String, dynamic>> loadCatalog() async {
    final raw = await rootBundle.loadString('assets/data/books.json');
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) return decoded;
    return {'books': <dynamic>[], 'categories': <dynamic>[]};
  }

  // --- API stubs (not used while data is local) ---
  // Point ConfigureController.url at your backend, then call these instead
  // of [loadCatalog] when you want to test the API.

  Future getBooks({int page = 1, int limit = 10}) async {
    final response = await dio.get(
      'books',
      queryParameters: {'page': page, 'limit': limit},
    );
    return response.data;
  }

  Future getBookById(String id) async {
    final response = await dio.get('books/$id');
    return response.data;
  }

  Future searchBooks(String query) async {
    final response = await dio.get(
      'books/search',
      queryParameters: {'q': query},
    );
    return response.data;
  }
}
