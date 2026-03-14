class Hotel {
  final String hotelName;
  final double hotelPrice;
  final String hotelLocation;
  final String cityName;
  final double hotelRating;
  final List<String> nearbyAttractions;
  final List<String> amenities;
  final String hotelImage;

  Hotel({
    required this.hotelName,
    required this.hotelPrice,
    required this.hotelLocation,
    required this.cityName,
    required this.hotelRating,
    required this.nearbyAttractions,
    required this.amenities,
    required this.hotelImage,

  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      hotelName: json['hotelName'],
      hotelPrice: json['hotelPrice'].toDouble(),
      hotelLocation: json['hotelLocation'],
      cityName: json['cityName'],
      hotelRating: json['hotelRating'].toDouble(),
      nearbyAttractions: List<String>.from(json['nearbyAttractions']),
      amenities: List<String>.from(json['amenities']),
      hotelImage: json['hotelImage'],
    );
  }
}

class HotelData {
  final List<Hotel> hotels;

  HotelData({required this.hotels});

  factory HotelData.fromJson(Map<String, dynamic> json) {
    return HotelData(
      hotels: List<Hotel>.from(json['hotels'].map((x) => Hotel.fromJson(x))),
    );
  }
}
