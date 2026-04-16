import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class NewsProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Article> _articles = [];
  List<Article> _filteredArticles = [];
  List<Article> _favorites = [];

  bool _isLoading = false;
  String _errorMessage = '';

  List<Article> get articles => _filteredArticles;
  List<Article> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchArticles() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _articles = await _apiService.fetchArticles();
      _filteredArticles = List.from(_articles);
    } catch (e) {
      _errorMessage = 'Lỗi tải dữ liệu. Vui lòng thử lại.';
    }

    _isLoading = false;
    notifyListeners();
  }

  void searchArticles(String keyword) {
    if (keyword.isEmpty) {
      _filteredArticles = List.from(_articles);
    } else {
      _filteredArticles = _articles.where((article) {
        return article.title.toLowerCase().contains(keyword.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void toggleFavorite(Article article) {
    final exists = _favorites.any((item) => item.id == article.id);

    if (exists) {
      _favorites.removeWhere((item) => item.id == article.id);
    } else {
      _favorites.add(article);
    }

    notifyListeners();
  }

  bool isFavorite(Article article) {
    return _favorites.any((item) => item.id == article.id);
  }
}