import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/hotel_card.dart';
import 'hotel_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>().favorites;
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          'No favorite hotels yet',
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final hotel = favorites[index];
          return HotelCard(
            imagePath: hotel.imagePath,
            hotelName: hotel.hotelName,
            location: hotel.location,
            rating: hotel.rating,
            price: hotel.price,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      HotelDetailsScreen(hotel: hotel),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
