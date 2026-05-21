import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _savedPackages = [];

  List<Map<String, dynamic>> get savedPackages => _savedPackages;

  bool isSaved(String title) {
    return _savedPackages.any((item) => item['title'] == title);
  }

  void toggleFavorite({
    required String title,
    required String image,
    required String price,
  }) {
    final exists =
    _savedPackages.any((item) => item['title'] == title);

    if (exists) {
      _savedPackages.removeWhere(
            (item) => item['title'] == title,
      );
    } else {
      _savedPackages.add({
        'title': title,
        'image': image,
        'price': price,
        'rating': '4.8',
      });
    }

    notifyListeners();
  }
}