import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/citypackage.dart';
import 'package:roamly/screens/bookHotelNowPage.dart';
import 'package:roamly/screens/bookcitypackagepage.dart';


class IndividualCityPage extends StatefulWidget {

  CityPackage cityPackage;

  IndividualCityPage({super.key,required this.cityPackage});

  @override
  State<IndividualCityPage> createState() => _IndividualCityPageState();
}

class _IndividualCityPageState extends State<IndividualCityPage> {

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Stack(
            children: [
              Container(
                height: 400,
                // color: Colors.green,
                decoration: BoxDecoration(
                  image: DecorationImage(image: Image.network(widget.cityPackage.cityImage).image,
                    fit: BoxFit.cover
                  )
                ),
              ),
              
              Positioned(
                top: 10,
                left: 10,
                child: IconButton.filledTonal(
                  onPressed: (){
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
              ),
              
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: Container(
                  height: 550,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(cardBorderRadius),
                      topRight: Radius.circular(cardBorderRadius),
                    )
                  ),
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(widget.cityPackage.cityName,
                          style: pageTitleTextStyle,
                        ),
                        subtitle: Text(widget.cityPackage.countryName,
                          style: GoogleFonts.ptSans(),
                        ),
                        trailing: IconButton(
                          onPressed: (){
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          icon: isFavorite ? Icon(Icons.favorite,color: Colors.red,) : Icon(Icons.favorite_border),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      
                      Text('About',
                        style: sectionTitleTextStyle,
                      ),
                      SizedBox(
                        height: 10,
                      ),

                      Text(widget.cityPackage.cityDescription,
                        style: GoogleFonts.ptSans(),
                      ),
                      SizedBox(
                        height: 10,
                      ),

                      Text('Including Services',
                        style: sectionTitleTextStyle,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text(widget.cityPackage.packageServices.join(', '),
                        style: GoogleFonts.ptSans(),
                      ),

                      SizedBox(
                        height: 20,
                      ),

                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RichText(
                        
                              text: TextSpan(
                                style: GoogleFonts.ptSans(
                                  color: Colors.black
                                ),
                                children: [
                                  TextSpan(
                                    text: gBPSign,
                                      style: TextStyle(
                                          fontSize: 22,

                                      )
                                  ),
                                  TextSpan(
                                    text: widget.cityPackage.packagePrice.toString(),
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold
                                    )
                                  ),
                                  TextSpan(
                                    text: ' for 2 people'
                                  )
                                ]
                              ),
                            ),
                            
                            ElevatedButton(
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> BookCityPackgePage(cityPackage: widget.cityPackage,)));
                              },
                              child: Text('Book Now'),
                            )
                          ],
                        ),
                      )
                      
                    ],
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
