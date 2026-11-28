import 'package:flutter/material.dart';
import '../model/moto.dart';
import '../data/moto_data.dart';

class MotoProvider extends ChangeNotifier {
  String searchQuery = '';
  String selectedCategory = 'Semua';

  final Set<String> _favorites = {};

  final List<String> categories = [
    'Semua',
    'Sport',
    'Matic',
    'Naked',
    'Adventure',
  ];

  List<Moto> get filteredMotos {
    return motoList.where((moto) {
      final matchesSearch =
          moto.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          moto.brand.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesCategory =
          selectedCategory == 'Semua' ||
          moto.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void searchMoto(String query) {
    searchQuery = query;
    notifyListeners();
  }

  void selectCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }

    notifyListeners();
  }

  bool isFavorite(String id) {
    return _favorites.contains(id);
  }
}