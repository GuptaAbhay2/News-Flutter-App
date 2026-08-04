import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Article> _articles = [];
  bool _isLoading = false;
  bool _isFetchingMore = false;
  String _error = '';
  int _currentPage = 1;
  String _currentCategory = 'general';

  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;
  bool get isFetchingMore => _isFetchingMore;
  String get error => _error;
  String get currentCategory => _currentCategory;

  Future<void> fetchNews(String category, {bool isRefresh = false}) async {
    if (isRefresh) {
      _currentPage = 1;
      _articles.clear();
    }
    
    _currentCategory = category;
    _isLoading = true;
    _error = '';
    notifyListeners(); 

    try {
      final newArticles = await _apiService.fetchNews(category, _currentPage);
      _articles = newArticles;
    } catch (e) {
      _error = 'Error fetching news. Please check your connection.';
    } finally {
      _isLoading = false;
      notifyListeners(); 
    }
  }

  
  Future<void> fetchMoreNews() async {
    if (_isFetchingMore || _isLoading) return;

    _isFetchingMore = true;
    _currentPage++;
    notifyListeners();

    try {
      final moreArticles = await _apiService.fetchNews(_currentCategory, _currentPage);
      _articles.addAll(moreArticles); 
    } catch (e) {
      _currentPage--; 
    } finally {
      _isFetchingMore = false;
      notifyListeners();
    }
  }
}