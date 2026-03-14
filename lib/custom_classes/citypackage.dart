class CityPackage {
  final String cityName;
  final String countryName;
  final String cityImage;
  final String cityDescription;
  final List<String> packageServices;
  final double packagePrice;
  final double cityRating;

  CityPackage({
    required this.cityName,
    required this.countryName,
    required this.cityImage,
    required this.cityDescription,
    required this.packageServices,
    required this.packagePrice,
    required this.cityRating,
  });

  factory CityPackage.fromJson(Map<String, dynamic> json) {
    return CityPackage(
      cityName: json['cityName'],
      countryName: json['countryName'],
      cityImage: json['cityImage'],
      cityDescription: json['cityDescription'],
      packageServices: List<String>.from(json['packageServices']),
      packagePrice: (json['packagePrice'] as num).toDouble(),
      cityRating: (json['cityRating'] as num).toDouble(),
    );
  }
}