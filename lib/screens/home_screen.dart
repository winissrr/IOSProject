import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/hotel.dart';
import '../services/hotel_api_service.dart';
import '../widgets/hotel_card.dart';
import '../providers/theme_provider.dart';
import 'hotel_details_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  final HotelApiService _apiService = HotelApiService();

  late Future<List<Hotel>> _hotelsFuture;

  List<Hotel> _hotels = [];

  String _searchQuery = '';
  String _selectedCity = 'All';
  double _maxPrice = 500;

  @override
  void initState() {
    super.initState();
    _hotelsFuture = _apiService.fetchHotels();
  }

  List<Hotel> get _filteredHotels {
    final query = _searchQuery.trim().toLowerCase();
    return _hotels.where((hotel) {
      final matchesSearch =
          hotel.hotelName.toLowerCase().contains(query) ||
              hotel.city.toLowerCase().contains(query) ||
              hotel.country.toLowerCase().contains(query);

      final matchesCity =
          _selectedCity == 'All' ||
              hotel.city == _selectedCity;

      final matchesPrice = hotel.price <= _maxPrice;
      return matchesSearch && matchesCity && matchesPrice;
    }).toList();
  }

  void _retryLoading() {
    setState(() {
      _hotelsFuture = _apiService.fetchHotels();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openHotelDetails(Hotel hotel) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => HotelDetailsScreen(
          hotel: hotel,
        ),
      ),
    );
  }

  void _openFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const FavoritesScreen(),
      ),
    );
  }

  Widget _buildHeader(double horizontalPadding) {
    final filteredHotels = _filteredHotels;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding, 20,
        horizontalPadding, 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Find your perfect stay',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Discover hotels for your next trip',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search hotels or destinations',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                tooltip: 'Clear search',
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
              )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (value) {
              setState(() => _searchQuery = value);
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'Choose destination',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _selectedCity,
            isExpanded: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
            items: const [
              DropdownMenuItem(
                value: 'All',
                child: Text('All destinations'),
              ),
              DropdownMenuItem(
                value: 'Almaty',
                child: Text('Almaty'),
              ),
              DropdownMenuItem(
                value: 'Dubai',
                child: Text('Dubai'),
              ),
              DropdownMenuItem(
                value: 'Istanbul',
                child: Text('Istanbul'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => _selectedCity = value);
              }
            },
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Maximum price per night',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                '\$${_maxPrice.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Color(0xFFC5A675),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Slider(
            value: _maxPrice,
            min: 50,
            max: 500,
            divisions: 45,
            activeColor: const Color(0xFFC5A675),
            label: '\$${_maxPrice.toStringAsFixed(0)}',
            onChanged: (value) {
              setState(() => _maxPrice = value);
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recommended hotels',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                '${filteredHotels.length} found',
                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildEmptyState(double horizontalPadding) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 36,
      ),
      child: Column(
        children: [
          Icon(
            Icons.hotel_outlined,
            size: 60,
            color: Colors.grey.shade500,
          ),
          const SizedBox(height: 12),
          const Text(
            'No hotels found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try changing your search or filters.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading hotels...'),
        ],
      ),
    );
  }

  Widget _buildErrorState(Object error) {
    final errorMessage = error
        .toString()
        .replaceFirst('Exception: ', '');
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 60,
            ),
            const SizedBox(height: 16),
            const Text(
              'Something went wrong',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _retryLoading,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotelList(double horizontalPadding) {
    final filteredHotels = _filteredHotels;
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: filteredHotels.isEmpty
          ? 1
          : filteredHotels.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          if (filteredHotels.isEmpty) {
            return Column(
              children: [
                _buildHeader(horizontalPadding),
                _buildEmptyState(horizontalPadding),
              ],
            );
          }
          return _buildHeader(horizontalPadding);
        }
        final hotel = filteredHotels[index - 1];
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
          ),
          child: HotelCard(
            imagePath: hotel.imagePath,
            hotelName: hotel.hotelName,
            location: hotel.location,
            rating: hotel.rating,
            price: hotel.price,
            onTap: () => _openHotelDetails(hotel),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'HotelTrip',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Change theme',
            icon: Icon(
              context.watch<ThemeProvider>().themeMode ==
                  ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
          IconButton(
            tooltip: 'Favorites',
            icon: const Icon(Icons.favorite),
            onPressed: _openFavorites,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final contentWidth = constraints.maxWidth > 900
              ? 900.0
              : constraints.maxWidth;
          final horizontalPadding = contentWidth < 420 ? 16.0 : 24.0;
          return Center(
            child: SizedBox(
              width: contentWidth,
              child: FutureBuilder<List<Hotel>>(
                future: _hotelsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return _buildLoadingState();
                  }
                  if (snapshot.hasError) {
                    return _buildErrorState(snapshot.error!);
                  }
                  if (snapshot.hasData) {
                    _hotels = snapshot.data!;
                    return _buildHotelList(horizontalPadding);
                  }
                  return _buildErrorState(
                    Exception('No hotel data available'),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
