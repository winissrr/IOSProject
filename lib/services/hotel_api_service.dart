import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/hotel.dart';

class HotelApiService {
  static const String baseUrl =
      'https://6b24f0e8b0d81f3ce2a09f99.mockapi.io/hotels';

  Future<List<Hotel>> fetchHotels() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((json) => Hotel.fromJson(json))
          .toList();
    } else {
      throw Exception(
        'Failed to load hotels: ${response.statusCode}',
      );
    }
  }
}
