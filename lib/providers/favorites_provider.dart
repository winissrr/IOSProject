import 'package:flutter/material.dart';
import '../models/hotel.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Hotel> _favorites = [];

  List<Hotel> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(Hotel hotel) {
    return _favorites.any(
          (item) => item.hotelName == hotel.hotelName,
    );
  }

  void toggleFavorite(Hotel hotel) {
    if (isFavorite(hotel)) {
      _favorites.removeWhere(
            (item) => item.hotelName == hotel.hotelName,
      );
    } else {
      _favorites.add(hotel);
    }

    notifyListeners();
  }
}
