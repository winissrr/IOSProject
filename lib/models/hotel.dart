class Hotel {
  final String hotelName;
  final String location;
  final String city;
  final String country;
  final String imagePath;
  final double rating;
  final double price;

  const Hotel({
    required this.hotelName,
    required this.location,
    required this.city,
    required this.country,
    required this.imagePath,
    required this.rating,
    required this.price,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      hotelName: json['hotelName'] as String,
      location: json['location'] as String,
      city: json['city'] as String? ?? json['location'] as String,
      country: json['country'] as String,
      imagePath: json['imagePath'] as String,
      rating: (json['rating'] as num).toDouble(),
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hotelName': hotelName,
      'location': location,
      'city': city,
      'country': country,
      'imagePath': imagePath,
      'rating': rating,
      'price': price,
    };
  }
}
