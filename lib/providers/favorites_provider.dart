import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/hotel.dart';

class FavoritesProvider extends ChangeNotifier {
  static const String _storageKey = 'favorite_hotels';

  final List<Hotel> _favorites = [];

  List<Hotel> get favorites => List.unmodifiable(_favorites);

  bool _isLoading = true;

  bool get isLoading => _isLoading;

  FavoritesProvider() {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedFavorites = prefs.getString(_storageKey);
      if (savedFavorites != null) {
        final List<dynamic> decodedData = jsonDecode(savedFavorites);
        _favorites
          ..clear()
          ..addAll(
            decodedData.map(
                  (item) => Hotel.fromJson(
                Map<String, dynamic>.from(item),
              ),
            ),
          );
      }
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final encodedFavorites = jsonEncode(
      _favorites.map((hotel) => hotel.toJson()).toList(),
    );

    await prefs.setString(_storageKey, encodedFavorites);
  }

  bool isFavorite(Hotel hotel) {
    return _favorites.any(
          (item) => item.hotelName == hotel.hotelName,
    );
  }

  Future<void> toggleFavorite(Hotel hotel) async {
    if (isFavorite(hotel)) {
      _favorites.removeWhere(
            (item) => item.hotelName == hotel.hotelName,
      );
    } else {
      _favorites.add(hotel);
    }
    notifyListeners();

    try {
      await _saveFavorites();
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }
}
