import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/hotel_card.dart';
import 'hotel_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  static const Color champagne = Color(0xFFC5A675);
  static const Color beige = Color(0xFFE8DCCB);
  static const Color brown = Color(0xFF725B48);

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>().favorites;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Favorites',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: favorites.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 75,
              color: champagne,
            ),
            const SizedBox(height: 20),
            Text(
              'No favorite hotels yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDark ? beige : brown,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your favorite hotels will appear here.',
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.white60 : Colors.black54,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final hotel = favorites[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: HotelCard(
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
            ),
          );
        },
      ),
    );
  }
}
