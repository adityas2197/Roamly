

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

List<String> categoriesTitles = [
  'Hotels',
  'Trips',
  'Flights',
  "Holiday\nPackages"
];

TextStyle? sectionTitleTextStyle = GoogleFonts.ptSans(
  fontSize: 16,
  fontWeight: FontWeight.w700,
);

TextStyle? pageTitleTextStyle = GoogleFonts.ptSans(
  fontSize: 20,
  fontWeight: FontWeight.w700,
);

TextStyle? cardTitleTextStyle = GoogleFonts.ptSans(
  fontSize: 15,
);

double cardBorderRadius = 28.0;

String gBPSign = '£';

List<IconData> profilePageIcons = [
  Icons.credit_card,
  Icons.location_on_outlined,
  CupertinoIcons.bell,
];

List<String> profilePageTitles = [
  'Payment Methods',
  'Addresses',
  'Notifications',



];

List<String> profilePageSubTitles = [
  '3 Cards Linked',
  'Add or remove Address',
  'Manage Notifications',
];

List<String> chipTitleList = [
  'All',
  'Popular',
  'Favorites',
  'Nearest',
  'By Cost',

];

List<String> flightClassTitleList = [
  'Economy/Premium Economy',
  'Premium Economy',
  'Business/First',
  'Business',
  'First',

];

String selectClass = 'Select Class';
int selectedIndex = 0;
int adult = 0;
int child = 0;
int infants = 0;

bool isGoogleSigningIn = false;

String googleAiApiKey = "AIzaSyCjvAxqkkKpRGmmIl6zblasWn6gdUKCZpg";

String stripePublishableKey = "pk_test_51R4X2iF73594Ia7V9rxlieeyhVg4ODgtyxxG3ifhSxIKlVbPD7b2gUplolJq5nCbhx303EgnLxCEKyONKECOxzxx00YdTous4C";
