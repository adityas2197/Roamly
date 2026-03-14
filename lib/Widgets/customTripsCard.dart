import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/Widgets/customRatingBar.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/citypackage.dart';
import 'package:roamly/screens/individualCityPage.dart';

class CustomTripsCard extends StatefulWidget {

  CityPackage cityPackage;

  CustomTripsCard({super.key,required this.cityPackage});

  @override
  State<CustomTripsCard> createState() => _CustomTripsCardState();
}

class _CustomTripsCardState extends State<CustomTripsCard> {
  @override
  Widget build(BuildContext context) {
    return customTripCardWidget();
  }

  Widget customTripCardWidget(){
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> IndividualCityPage(cityPackage: widget.cityPackage,)));
      },
      child: Container(
        height: 200,
        decoration: BoxDecoration(
        ),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardBorderRadius),
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(cardBorderRadius),
                  image: DecorationImage(
                    image: Image.network(widget.cityPackage.cityImage).image,
                    fit: BoxFit.cover
                  ),

                ),
                // color: Colors.red,
              ),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(cardBorderRadius),
                  gradient: LinearGradient(
                    colors: [
                      Colors.black54,
                      Colors.transparent

                      ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter
                  )

                ),

              ),

              Positioned(
                bottom: 20,
                left: 10,
                right: 0,
                child: ListTile(
                  title: Text(
                    widget.cityPackage.cityName,
                    style: GoogleFonts.ptSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white
                    ),
                  ),
                  subtitle: CustomRatingBar(rating: widget.cityPackage.cityRating),
                  trailing: Icon(Icons.arrow_forward),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}
