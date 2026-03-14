import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/citypackage.dart';
import 'package:roamly/screens/individualCityPage.dart';


class CustomPopularPlacesCard extends StatefulWidget {

  CityPackage cityPackage;

  CustomPopularPlacesCard({super.key,required this.cityPackage});

  @override
  State<CustomPopularPlacesCard> createState() => _CustomPopularPlacesCardState();
}

class _CustomPopularPlacesCardState extends State<CustomPopularPlacesCard> {
  @override
  Widget build(BuildContext context) {
    return customPopularPlacesCard();
  }

  Widget customPopularPlacesCard() {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> IndividualCityPage(cityPackage: widget.cityPackage,)));
      },
      child: Container(
        height: 100,
        width: 150,
        child: Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28)
          ),
          child: Stack(
            children: [

              Container(
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(cardBorderRadius),
                  image: DecorationImage(
                    image: Image.network(widget.cityPackage.cityImage).image,
                    fit: BoxFit.cover

                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(cardBorderRadius),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black45,
                      Colors.transparent
                    ],
                  )

                ),
              ),

              Positioned(
                bottom: 10,
                left: 20,
                child: Text(widget.cityPackage.cityName,
                  style: GoogleFonts.ptSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),

              Positioned(
                top: 2,
                left: 8,
                child: Chip(
                  backgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(cardBorderRadius),
                  ),
                  label: Text('$gBPSign''${widget.cityPackage.packagePrice}',
                    style: GoogleFonts.ptSans(
                      fontSize: 10
                    ),
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }

}
