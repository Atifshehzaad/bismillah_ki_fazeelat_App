import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkProvider with ChangeNotifier {
  List<String> _bookmarkedTitles = [];

  List<String> get bookmarkedTitles => _bookmarkedTitles;

  BookmarkProvider() {
    _loadBookmarks();
  }

  void _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    _bookmarkedTitles = prefs.getStringList('bookmarks') ?? [];
    notifyListeners();
  }

  void toggleBookmark(String title) async {
    if (_bookmarkedTitles.contains(title)) {
      _bookmarkedTitles.remove(title);
    } else {
      _bookmarkedTitles.add(title);
    }
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('bookmarks', _bookmarkedTitles);
  }

  bool isBookmarked(String title) {
    return _bookmarkedTitles.contains(title);
  }
}
