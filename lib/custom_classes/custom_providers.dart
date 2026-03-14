import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:roamly/custom_classes/citypackage.dart';
import 'package:roamly/custom_classes/hotel.dart';
import 'package:roamly/custom_classes/tripDetails.dart';
import 'package:roamly/custom_classes/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserDataProvider with ChangeNotifier {
  UserClass _user = UserClass();
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  UserClass get user => _user;

  Future<void> loadUserData(String userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      DocumentSnapshot doc =
      await FirebaseFirestore.instance.collection('users').doc(userId).get();
      if (doc.exists) {
        _user = UserClass.fromFirestore(doc);
      } else {
        _user = UserClass(); // Clear user data if doc doesn't exists.
      }
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print("Error loading user data: $e");
    }
  }

  Future<void> saveUserData(String userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .set(_user.toFirestore());
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print("Error saving user data: $e");
    }
  }

  void updateUser(UserClass newUser) {
    _user = newUser;
    notifyListeners();
  }

  void updateImageUrl(String imageUrl) {
    _user = _user.copyWith(imageUrl: imageUrl);
    notifyListeners();
  }

  void updateName(String name) {
    _user = _user.copyWith(name: name);
    notifyListeners();
  }

  void updateEmail(String email) {
    _user = _user.copyWith(email: email);
    notifyListeners();
  }

  void updateDateOfBirth(DateTime dateOfBirth) {
    _user = _user.copyWith(dateOfBirth: dateOfBirth);
    notifyListeners();
  }

  void updatePassword(String password) {
    _user = _user.copyWith(password: password);
    notifyListeners();
  }

  void updatePhoneNumber(String phoneNumber) {
    _user = _user.copyWith(phoneNumber: phoneNumber);
    notifyListeners();
  }

  void clearUser() {
    _user = UserClass();
    notifyListeners();
  }
}

class TripDetailsProvider extends ChangeNotifier {
  List<TripDetails> _tripDetailsList = [];

  List<TripDetails> get tripDetailsList => _tripDetailsList;

  void addTripDetails(TripDetails tripDetails) {
    _tripDetailsList.add(tripDetails);
    notifyListeners();
  }

  void removeTripDetails(int index) {
    if (index >= 0 && index < _tripDetailsList.length) {
      _tripDetailsList.removeAt(index);
      notifyListeners();
    }
  }

  void updateTripDetails(int index, TripDetails updatedTripDetails) {
    if (index >= 0 && index < _tripDetailsList.length) {
      _tripDetailsList[index] = updatedTripDetails;
      notifyListeners();
    }
  }

  void clearTripDetails() {
    _tripDetailsList.clear();
    notifyListeners();
  }
}

class ExpenseDetailsProvider with ChangeNotifier{

}

class HotelProvider extends ChangeNotifier {
  List<Hotel> _hotels = [];
  List<Hotel> get hotels => _hotels;

  Future<void> loadHotelsFromAssets(String assetPath) async {
    try {
      final String jsonString = await rootBundle.loadString(assetPath);
      final decodedData = json.decode(jsonString);
      final hotelData = HotelData.fromJson(decodedData);
      _hotels = hotelData.hotels;
      notifyListeners();
    } catch (e) {
      print('Error loading hotels from assets: $e');
    }
  }

  List<Hotel> searchHotels(String query) {
    if (query.isEmpty) {
      return _hotels;
    }
    return _hotels
        .where((hotel) =>
    hotel.hotelName.toLowerCase().contains(query.toLowerCase()) ||
        hotel.cityName.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}

class CityPackageProvider extends ChangeNotifier {
  List<CityPackage> _cityPackages = [];
  List<CityPackage> get cityPackages => _cityPackages;

  Future<void> loadCityPackagesFromAssets(String assetPath) async {
    try {
      final String jsonString = await rootBundle.loadString(assetPath);
      final List<dynamic> decodedData = json.decode(jsonString); // Decode into List
      _cityPackages = decodedData.map((json) => CityPackage.fromJson(json)).toList(); // Map and convert
      notifyListeners();
    } catch (e) {
      print('Error loading city packages from assets: $e');
    }
  }

  // Example: Search by city name
  List<CityPackage> searchCityPackages(String query) {
    if (query.isEmpty) {
      return _cityPackages;
    }
    return _cityPackages
        .where((package) =>
        package.cityName.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}

class LocationProvider extends ChangeNotifier {
  String _currentCity = '';
  String get currentCity => _currentCity;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> determinePosition() async {
    _isLoading = true;
    _errorMessage = ''; // Clear any previous error
    // notifyListeners();

    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _errorMessage = 'Location services are disabled.';
      _isLoading = false;
      notifyListeners();
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _errorMessage = 'Location permissions are denied';
        _isLoading = false;
        notifyListeners();
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _errorMessage =
      'Location permissions are permanently denied, we cannot request permissions.';
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placemarks =
      await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        _currentCity = placemark.subAdministrativeArea ?? ''; // Get the city
        _isLoading = false;
        notifyListeners();
      } else {
        _errorMessage = "Could not find a city for your location.";
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Error getting location: $e';
      _isLoading = false;
      notifyListeners();
    }
  }
}

class CreateAccountProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  User? _user;
  User? get user => _user;
  String _errorMessage = '';
  String get errorMessage => _errorMessage;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> createUserWithEmailAndPassword(
      {required String name,
        required String email,
        required String password,
        required DateTime birthdate,
        File? profileImage}) async {
    _errorMessage = '';
    _isLoading = true;
    notifyListeners();

    try {
      UserCredential userCredential =
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;

      String? imageUrl;
      if (profileImage != null) {
        imageUrl = await _uploadProfileImage(profileImage);
      }

      await _firestore.collection('users').doc(_user!.uid).set({
        'name': name,
        'email': email,
        'birthdate': birthdate,
        'profileImageUrl': imageUrl,
      });

      _isLoading = false;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'An error occurred.';
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'An unexpected error occurred.';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> _uploadProfileImage(File image) async {
    try {
      final Reference storageReference =
      _storage.ref().child('profile_images/${_user!.uid}/${DateTime.now()}.png');

      final UploadTask uploadTask = storageReference.putFile(File(image.path));
      final TaskSnapshot snapshot = await uploadTask;
      final String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  Future<void> signInWithEmailAndPassword(
      {required String email, required String password}) async {
    _errorMessage = '';
    _isLoading = true;
    notifyListeners();
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;
      _isLoading = false;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'An error occurred.';
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'An unexpected error occurred.';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }

}

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    notifyListeners();
  }

  Future<void> login() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    _isLoggedIn = false;
    notifyListeners();
  }
}

