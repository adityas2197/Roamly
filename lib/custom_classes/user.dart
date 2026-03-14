import 'package:cloud_firestore/cloud_firestore.dart';

class UserClass {
  String? imageUrl;
  String? name;
  String? email;
  DateTime? dateOfBirth;
  String? password;
  String? phoneNumber;

  UserClass({
    this.imageUrl,
    this.name,
    this.email,
    this.dateOfBirth,
    this.password,
    this.phoneNumber,
  });

  UserClass copyWith({
    String? imageUrl,
    String? name,
    String? email,
    DateTime? dateOfBirth,
    String? password,
    String? phoneNumber,
  }) {
    return UserClass(
      imageUrl: imageUrl ?? this.imageUrl,
      name: name ?? this.name,
      email: email ?? this.email,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      password: password ?? this.password,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }

  factory UserClass.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return UserClass(
      imageUrl: data['imageUrl'],
      name: data['name'],
      email: data['email'],
      dateOfBirth: (data['dateOfBirth'] as Timestamp?)?.toDate(), // Handle null
      password: data['password'],
      phoneNumber: data['phoneNumber'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'imageUrl': imageUrl,
      'name': name,
      'email': email,
      'dateOfBirth': dateOfBirth,
      'password': password,
      'phoneNumber': phoneNumber,
    };
  }
}