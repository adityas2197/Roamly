import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:roamly/Widgets/customProfilePageListTile.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';
import 'package:roamly/screens/editProfilePage.dart';
import 'package:roamly/screens/loginpage.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {


  @override
  void initState() {
    super.initState();

  }

  Future<void> signOut() async {
    try {
      // Firebase Auth Sign Out
      await FirebaseAuth.instance.signOut();

      // Google Sign-In Sign Out (if applicable)
      final GoogleSignIn googleSignIn = GoogleSignIn();
      if (await googleSignIn.isSignedIn()) {
        await googleSignIn.signOut();
      }

      Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));

      print('User signed out successfully.');
    } catch (e) {
      print('Error signing out: $e');

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('User Profile',
          style: GoogleFonts.ptSans(),
        ),
        actions: [
          IconButton(onPressed: (){
            signOut();
          }, icon: Icon(Icons.settings))
        ],
      ),
      drawer: Drawer(
      ),
      body: Consumer<UserDataProvider>(
        builder: (BuildContext context, value, Widget? child) {
          return Container(
            height: MediaQuery.of(context).size.height,
            // padding: EdgeInsets.symmetric(horizontal: 10),
            child: Stack(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Container(
                  height: 400,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 60,
                        ),

                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 55,
                              backgroundImage: value.user.imageUrl == null ? Image.asset('assets/phone_icon.png').image : Image.network(value.user.imageUrl!).image,
                            ),

                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: IconButton.filledTonal(
                                onPressed: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=> EditProfilePage(user: value.user)));
                                },
                                icon: Icon(CupertinoIcons.pencil),
                              ),
                            )
                          ],
                        ),

                        SizedBox(
                          height: 20,
                        ),
                        
                        value.user.name == null

                            ? Text('Aditya',
                            style: GoogleFonts.ptSans(
                                fontSize: 20,
                                fontWeight: FontWeight.w700
                            ),
                        )

                            : Text(value.user.name!,
                          style: GoogleFonts.ptSans(
                              fontSize: 20,
                              fontWeight: FontWeight.w700
                          ),
                        ),

                        value.user.email == null

                            ? Text('N1323396@my.ntu.uk.ac',
                          style: GoogleFonts.ptSans(
                              fontSize: 18,
                          ),
                        )

                            : Text(value.user.email!,
                          style: GoogleFonts.ptSans(
                              fontSize: 18,

                          ),
                        ),

                      ],
                    ),
                  ),
                ),


                Positioned(
                  bottom: 0,
                  right: 0,
                  left: 0,
                  child: Container(
                    height: 400,
                    padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      // color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(cardBorderRadius),
                        topRight: Radius.circular(cardBorderRadius),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('My Bookings',
                          style: GoogleFonts.ptSans(
                              fontSize: 20,
                              fontWeight: FontWeight.w700
                          ),
                        ),

                        SizedBox(
                          height: 20,
                        ),

                        Expanded(
                          child: Consumer<TripDetailsProvider>(
                            builder: (BuildContext context, value, Widget? child) {
                              return value.tripDetailsList.isEmpty
                          
                                  ? Center(child: Text('No bookings available',style: GoogleFonts.ptSans(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                              ),))
                          
                                  : ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: value.tripDetailsList.length,
                                  itemBuilder: (BuildContext context, int index) {
                          
                                    var trip = value.tripDetailsList[index];
                          
                          
                                    return ExpansionTile(
                                      title: Text(trip.hotelOrCityName),
                                      subtitle: Text(trip.location),
                                      children: [
                                        QrImageView(
                                          size: 200,
                                          data: '${trip.hotelOrCityName} ${trip.location} ${trip.price}',
                                        ),
                                      ],
                                    );
                                  },
                                );
                            },
                          ),
                        )
                      ],
                    )
                    // child: Consumer<Boo>()
                  ),
                ),




              ],
            ),
          );
        },
      ),
    );
  }

}
