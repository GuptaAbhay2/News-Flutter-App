import 'package:flutter/material.dart';
import '../models/article.dart';

class BookmarkProvider with ChangeNotifier {
  final List<Article> _bookmarkedArticles = [];

  List<Article> get bookmarkedArticles => _bookmarkedArticles;

  bool isBookmarked(Article article) {
    return _bookmarkedArticles.any((element) => element.url == article.url);
  }

  void toggleBookmark(Article article) {
    if (isBookmarked(article)) {
      _bookmarkedArticles.removeWhere((element) => element.url == article.url);
    } else {
      _bookmarkedArticles.add(article);
    }
    notifyListeners();
  }
}