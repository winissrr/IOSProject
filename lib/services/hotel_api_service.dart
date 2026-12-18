import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/hotel.dart';

class HotelApiService {
  static const String baseUrl = 'https://6b24f0e8b0d81f3ce2a09f99.mockapi.io/hotels';

  Future<List<Hotel>> fetchHotels() async {
    try {
      final response = await http
          .get(Uri.parse(baseUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);

        if (decodedData is! List) {
          throw const FormatException(
            'Invalid API response format',
          );
        }
        return decodedData.map((json) {
          if (json is! Map<String, dynamic>) {
            throw const FormatException(
              'Invalid hotel data',
            );
          }
          return Hotel.fromJson(json);
        }).toList();
      }
      throw HttpException(
        'Failed to load hotels. Status code: ${response.statusCode}',
      );
    } on SocketException {
      throw Exception(
        'No internet connection. Please check your network.',
      );
    } on TimeoutException {
      throw Exception(
        'Request timed out. Please try again.',
      );
    } on FormatException {
      throw Exception(
        'Invalid data received from the server.',
      );
    } catch (error) {
      throw Exception(
        'Unexpected error: $error',
      );
    }
  }
}
