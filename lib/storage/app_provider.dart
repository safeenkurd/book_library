import 'package:flutter/material.dart';

import '../utility/static_data.dart';

class AppProvider extends ChangeNotifier {
  int _tabIndex = 0;
  int get tabIndex => _tabIndex;
  set tabIndex(int value) {
    _tabIndex = value;
    notifyListeners();
  }

  bool _ready = false;
  bool get ready => _ready;
  set ready(bool value) {
    _ready = value;
    notifyListeners();
  }

  void markRecent(String bookId) {
    final list = List<String>.from(storage.read('recent_ids') ?? <String>[]);
    list.remove(bookId);
    list.insert(0, bookId);
    storage.write('recent_ids', list.take(20).toList());
    notifyListeners();
  }

  List<String> recentIds() {
    return List<String>.from(storage.read('recent_ids') ?? <String>[]);
  }
}
