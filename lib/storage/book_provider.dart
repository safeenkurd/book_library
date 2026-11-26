import 'package:flutter/material.dart';

import '../controller/book_controller.dart';
import 'app_provider.dart';

class BookProvider extends ChangeNotifier {
  List _books = [];
  List get books => _books;
  set books(List value) {
    _books = value;
    notifyListeners();
  }

  List _categories = [];
  List get categories => _categories;
  set categories(List value) {
    _categories = value;
    notifyListeners();
  }

  static const int discoverPageSize = 10;

  int _discoverVisibleCount = discoverPageSize;
  int get discoverVisibleCount => _discoverVisibleCount;

  bool _discoverLoadingMore = false;
  bool get discoverLoadingMore => _discoverLoadingMore;

  String _query = '';
  String get query => _query;
  set query(String value) {
    _query = value;
    resetDiscoverPagination();
  }

  String _category = 'All';
  String get category => _category;
  set category(String value) {
    _category = value;
    resetDiscoverPagination();
  }

  String _genre = 'All';
  String get genre => _genre;
  set genre(String value) {
    _genre = value;
    resetDiscoverPagination();
  }

  String _author = 'All';
  String get author => _author;
  set author(String value) {
    _author = value;
    resetDiscoverPagination();
  }

  bool _loading = true;
  bool get loading => _loading;
  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String _loadError = '';
  String get loadError => _loadError;
  set loadError(String value) {
    _loadError = value;
    notifyListeners();
  }

  bool get hasBooks => books.isNotEmpty;
  bool get hasLoadError => loadError.isNotEmpty;

  Future loadBooks() async {
    loading = true;
    loadError = '';
    try {
      final data = await BookController().loadCatalog();
      books = List.from(data['books'] ?? []);
      categories = List.from(data['categories'] ?? []);
      if (books.isEmpty) {
        loadError = 'No books found in the library catalog.';
      }
    } catch (e) {
      books = [];
      categories = [];
      loadError = 'Could not load books. Check assets and try again.';
    }
    loading = false;
  }

  List get featuredBooks =>
      books.where((b) => b['featured'] == true).toList();

  List recentlyAddedBooks() {
    final flagged = books.where((b) => b['recent'] == true).toList();
    if (flagged.isNotEmpty) return flagged;
    return books.reversed.take(12).toList();
  }

  List recentlyOpenedBooks(AppProvider app) {
    final ids = app.recentIds();
    final mapped = <Map>[];
    for (final id in ids) {
      for (final b in books) {
        if (b['id']?.toString() == id) {
          mapped.add(Map<String, dynamic>.from(b as Map));
          break;
        }
      }
    }
    return mapped;
  }

  List get authors {
    final set = <String>{};
    for (final b in books) {
      set.add(b['author'].toString());
    }
    final list = set.toList()..sort();
    return list;
  }

  List get genres {
    final set = <String>{};
    for (final b in books) {
      set.add(b['genre'].toString());
    }
    final list = set.toList()..sort();
    return list;
  }

  List get filteredBooks {
    return books.where((b) {
      final q = query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          b['title'].toString().toLowerCase().contains(q) ||
          b['author'].toString().toLowerCase().contains(q) ||
          b['genre'].toString().toLowerCase().contains(q) ||
          b['category'].toString().toLowerCase().contains(q);

      final matchesCategory =
          category == 'All' || b['category'].toString() == category;
      final matchesGenre = genre == 'All' || b['genre'].toString() == genre;
      final matchesAuthor =
          author == 'All' || b['author'].toString() == author;

      return matchesQuery && matchesCategory && matchesGenre && matchesAuthor;
    }).toList();
  }

  /// Current Discover page slice (for ListView.builder).
  List get pagedDiscoverBooks {
    final all = filteredBooks;
    final end = _discoverVisibleCount.clamp(0, all.length);
    return all.take(end).toList();
  }

  bool get discoverHasMore =>
      _discoverVisibleCount < filteredBooks.length;

  void resetDiscoverPagination() {
    _discoverVisibleCount = discoverPageSize;
    _discoverLoadingMore = false;
    notifyListeners();
  }

  Future<void> loadMoreDiscover() async {
    if (_discoverLoadingMore || !discoverHasMore) return;
    _discoverLoadingMore = true;
    notifyListeners();

    // Simulate page fetch delay for local catalog.
    await Future<void>.delayed(const Duration(milliseconds: 280));

    _discoverVisibleCount =
        (_discoverVisibleCount + discoverPageSize).clamp(0, filteredBooks.length);
    _discoverLoadingMore = false;
    notifyListeners();
  }

  Map? bookById(String id) {
    try {
      return books.firstWhere((b) => b['id'] == id) as Map;
    } catch (_) {
      return null;
    }
  }

  void clearFilters() {
    _query = '';
    _category = 'All';
    _genre = 'All';
    _author = 'All';
    resetDiscoverPagination();
  }
}
